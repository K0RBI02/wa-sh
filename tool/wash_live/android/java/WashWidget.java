package de.k0rbi02.wash_live;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.SystemClock;
import android.text.format.DateFormat;
import android.view.View;
import android.widget.RemoteViews;

import org.json.JSONObject;

import java.util.Date;

/**
 * Home screen widget: washer and dryer side by side, each with the time
 * left (counts down by itself), “done at” and progress.
 * Tap: free machine → start program 1, otherwise open the app.
 *
 * The app reports the state via {@link #save} (plugin method “widget”).
 */
public class WashWidget extends AppWidgetProvider {

    private static final String PREFS = "wash_widget";
    private static final String[] MACHINES = {"wash", "dry"};

    @Override
    public void onUpdate(Context ctx, AppWidgetManager mgr, int[] ids) {
        render(ctx, mgr, ids);
    }

    @Override
    public void onReceive(Context ctx, Intent intent) {
        super.onReceive(ctx, intent);
        // Our own alarm at the end of a run lands here too.
        if (AppWidgetManager.ACTION_APPWIDGET_UPDATE.equals(intent.getAction())
                && intent.getIntArrayExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS) == null) {
            refresh(ctx);
        }
    }

    /** State of a machine from the app: state = idle | running | finished. */
    static void save(Context ctx, String machine, String state, String program, long start, long end) {
        try {
            JSONObject j = new JSONObject()
                    .put("state", state)
                    .put("program", program == null ? "" : program)
                    .put("start", start)
                    .put("end", end);
            ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString(machine, j.toString()).apply();
        } catch (Exception ignored) {
        }
        refresh(ctx);
    }

    static void refresh(Context ctx) {
        AppWidgetManager mgr = AppWidgetManager.getInstance(ctx);
        int[] ids = mgr.getAppWidgetIds(new ComponentName(ctx, WashWidget.class));
        if (ids.length > 0) render(ctx, mgr, ids);
    }

    private static void render(Context ctx, AppWidgetManager mgr, int[] ids) {
        SharedPreferences prefs = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        RemoteViews views = new RemoteViews(ctx.getPackageName(), R.layout.wash_widget);
        long now = System.currentTimeMillis();
        long nextEnd = Long.MAX_VALUE;

        for (String m : MACHINES) {
            boolean wash = "wash".equals(m);
            int title = wash ? R.id.wash_title : R.id.dry_title;
            int timer = wash ? R.id.wash_timer : R.id.dry_timer;
            int status = wash ? R.id.wash_status : R.id.dry_status;
            int sub = wash ? R.id.wash_sub : R.id.dry_sub;
            int bar = wash ? R.id.wash_progress : R.id.dry_progress;
            int cell = wash ? R.id.wash_cell : R.id.dry_cell;

            views.setTextViewText(title, ctx.getString(wash ? R.string.wash_widget_wash : R.string.wash_widget_dry));

            String state = "idle", program = "";
            long start = 0, end = 0;
            try {
                String raw = prefs.getString(m, null);
                if (raw != null) {
                    JSONObject j = new JSONObject(raw);
                    state = j.optString("state", "idle");
                    program = j.optString("program", "");
                    start = j.optLong("start");
                    end = j.optLong("end");
                }
            } catch (Exception ignored) {
            }

            boolean running = !"idle".equals(state) && end > now;
            boolean done = !"idle".equals(state) && end > 0 && end <= now;

            if (running) {
                views.setViewVisibility(timer, View.VISIBLE);
                views.setViewVisibility(status, View.GONE);
                // The Chronometer counts down by itself, no widget update needed.
                if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.N) {
                    views.setChronometer(timer, SystemClock.elapsedRealtime() + (end - now), null, true);
                    views.setChronometerCountDown(timer, true);
                } else {
                    views.setChronometer(timer, SystemClock.elapsedRealtime() - (now - start), null, true);
                }
                String clock = DateFormat.getTimeFormat(ctx).format(new Date(end));
                views.setTextViewText(sub, program.isEmpty()
                        ? ctx.getString(R.string.wash_widget_done_at, clock)
                        : ctx.getString(R.string.wash_widget_done_at, clock) + " · " + program);
                views.setViewVisibility(bar, View.VISIBLE);
                long total = Math.max(1, end - start);
                views.setProgressBar(bar, 100, (int) Math.max(0, Math.min(100, (now - start) * 100 / total)), false);
                nextEnd = Math.min(nextEnd, end);
                views.setOnClickPendingIntent(cell, open(ctx, m, wash ? 11 : 21));
            } else {
                views.setViewVisibility(timer, View.GONE);
                views.setViewVisibility(status, View.VISIBLE);
                views.setViewVisibility(bar, View.GONE);
                views.setChronometer(timer, SystemClock.elapsedRealtime(), null, false);
                if (done) {
                    views.setTextViewText(status, ctx.getString(R.string.wash_widget_done));
                    views.setTextViewText(sub, ctx.getString(R.string.wash_widget_collect));
                    views.setOnClickPendingIntent(cell, open(ctx, m, wash ? 12 : 22));
                } else {
                    views.setTextViewText(status, ctx.getString(R.string.wash_widget_free));
                    views.setTextViewText(sub, ctx.getString(R.string.wash_widget_tap));
                    views.setOnClickPendingIntent(cell, startLink(ctx, m, wash ? 13 : 23));
                }
            }
        }

        for (int id : ids) mgr.updateAppWidget(id, views);
        scheduleAt(ctx, nextEnd);
    }

    /** Open the app, straight at this machine (like the “running” display). */
    private static PendingIntent open(Context ctx, String machine, int code) {
        Intent intent = ctx.getPackageManager().getLaunchIntentForPackage(ctx.getPackageName());
        if (intent == null) intent = new Intent();
        intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        intent.putExtra(LiveRunService.EXTRA_MACHINE, machine);
        return PendingIntent.getActivity(ctx, 900 + code, intent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    /** Freie Maschine: wash://start?machine=…&program=1 – startet sofort. */
    private static PendingIntent startLink(Context ctx, String machine, int code) {
        Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse("wash://start?machine=" + machine + "&program=1"));
        intent.setPackage(ctx.getPackageName());
        intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        return PendingIntent.getActivity(ctx, 900 + code, intent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    /** Redraw at the end of the next run (“Done!”). Inexact is fine. */
    private static void scheduleAt(Context ctx, long when) {
        AlarmManager am = (AlarmManager) ctx.getSystemService(Context.ALARM_SERVICE);
        Intent i = new Intent(ctx, WashWidget.class).setAction(AppWidgetManager.ACTION_APPWIDGET_UPDATE);
        PendingIntent pi = PendingIntent.getBroadcast(ctx, 990, i,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
        am.cancel(pi);
        if (when != Long.MAX_VALUE) am.set(AlarmManager.RTC, when + 1000, pi);
    }
}
