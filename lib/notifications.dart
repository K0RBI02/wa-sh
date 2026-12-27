import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'l10n.dart';
import 'models.dart';

/// Schedules the reminders for washer and dryer – independently of each
/// other, so both can run at the same time.
///
/// IDs per machine: base + 0 = “almost done”, base + 1 = “done”,
/// base + 2 = “remind me again”, base + 4 = “not collected yet?”.
/// (base + 3 belongs to the native “running” display from the wash_live plugin.)
class Notifier {
  Notifier._();
  static final Notifier instance = Notifier._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  /// Called when someone taps a notification or one of its buttons.
  /// [action] is `null` (tap on the message itself),
  /// [actionFinish] or [actionOverview].
  void Function(Machine machine, String? action)? onOpen;

  static const actionFinish = 'finish';
  static const actionOverview = 'overview';

  /// Notification categories. The Android settings show them grouped by
  /// machine, and each can be switched off or adjusted on its own:
  ///
  /// Washer / Dryer
  ///   · Running            (silent, persistent – comes from the wash_live plugin)
  ///   · Almost done        (10 minutes before)
  ///   · Done               (important, with sound)
  ///   · Nudges             (“remind me again”, “not collected yet?”)
  static Map<_Kind, (String, String, Importance)> get _kinds => {
        _Kind.soon: (t.chSoon, t.chSoonDesc, Importance.defaultImportance),
        _Kind.done: (t.chDone, t.chDoneDesc, Importance.high),
        _Kind.nudge: (t.chNudge, t.chNudgeDesc, Importance.defaultImportance),
      };

  static String _channelId(Machine m, _Kind k) => '${m.name}_${k.name}';

  /// Old channels from version 0.1/0.2 – removed at launch.
  static const _legacyChannels = ['wash_reminders', 'wash_live'];

  /// Creates the channels – and renames them after a language change
  /// (Android picks up new names for existing channels).
  Future<void> refreshChannels() => _createChannels();

  Future<void> _createChannels() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    for (final m in Machine.values) {
      await android.createNotificationChannelGroup(
        AndroidNotificationChannelGroup(
          m.name,
          m.label,
          description: t.groupDesc(m),
        ),
      );
      // The plugin creates “Running” – done here up front so the list is complete.
      await android.createNotificationChannel(AndroidNotificationChannel(
        '${m.name}_running',
        t.chRunning,
        description: t.chRunningDesc,
        groupId: m.name,
        importance: Importance.low,
        playSound: false,
        enableVibration: false,
        showBadge: false,
      ));
      for (final e in _kinds.entries) {
        final (name, desc, importance) = e.value;
        await android.createNotificationChannel(AndroidNotificationChannel(
          _channelId(m, e.key),
          name,
          description: desc,
          groupId: m.name,
          importance: importance,
        ));
      }
    }
    for (final id in _legacyChannels) {
      try {
        await android.deleteNotificationChannel(channelId: id);
      } catch (_) {}
    }
  }

  NotificationDetails _details(Machine m, _Kind k) {
    final (name, desc, importance) = _kinds[k]!;
    return NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId(m, k),
        name,
        channelDescription: desc,
        importance: importance,
        priority: k == _Kind.done ? Priority.high : Priority.defaultPriority,
        category: AndroidNotificationCategory.reminder,
        groupKey: 'wash.${m.name}',
        color: const Color(0xFF212529),
        visibility: NotificationVisibility.public,
      ),
      iOS: DarwinNotificationDetails(
        // Stacked per machine in Notification Center.
        threadIdentifier: m.name,
        // “Done” may break through a Focus (needs the capability “Time
        // Sensitive Notifications” in the Xcode project, otherwise normal).
        interruptionLevel: k == _Kind.done ? InterruptionLevel.timeSensitive : InterruptionLevel.active,
      ),
    );
  }

  Future<void> init() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@drawable/ic_stat_wash'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (r) => _handle(r.payload, r.actionId),
    );

    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      _pendingLaunchPayload = launch!.notificationResponse?.payload;
      _pendingLaunchAction = launch.notificationResponse?.actionId;
    }
    await _createChannels();
    _ready = true;
  }

  String? _pendingLaunchPayload;
  String? _pendingLaunchAction;

  /// If the app was launched from a notification: open it now.
  void consumeLaunch() {
    final p = _pendingLaunchPayload;
    final a = _pendingLaunchAction;
    _pendingLaunchPayload = null;
    _pendingLaunchAction = null;
    _handle(p, a);
  }

  void _handle(String? payload, String? action) {
    if (payload == null) return;
    Machine m;
    try {
      m = Machine.values.byName(payload);
    } catch (_) {
      return;
    }
    onOpen?.call(m, (action == null || action.isEmpty) ? null : action);
  }

  /// Asks for the required permissions when the first load is started.
  Future<void> requestPermissions() async {
    if (!_ready) return;
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
    await android?.requestExactAlarmsPermission();
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    await ios?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> scheduleRun(Run run) async {
    if (!_ready) return;
    await cancel(run.machine);
    final now = DateTime.now();
    final soon = run.end.subtract(reminderLead);
    if (soon.isAfter(now)) {
      await _at(
        run.machine.notificationBase,
        soon,
        t.soonTitle,
        t.soonBody(run.machine, reminderLead.inMinutes),
        run.machine,
        _Kind.soon,
      );
    }
    if (run.end.isAfter(now)) {
      await _at(
        run.machine.notificationBase + 1,
        run.end,
        t.doneTitle(run.machine),
        t.doneNotifBody,
        run.machine,
        _Kind.done,
      );
    }
    // Nudge if nothing has been collected 15 minutes after “done”.
    final nudge = run.end.add(const Duration(minutes: 15));
    if (nudge.isAfter(now)) {
      await _at(
        run.machine.notificationBase + 4,
        nudge,
        t.nudgeTitle,
        '${run.machine.label}: ${t.nudges[run.end.minute % t.nudges.length]}',
        run.machine,
        _Kind.nudge,
      );
    }
  }

  Future<void> snooze(Machine machine, Duration delay) async {
    if (!_ready) return;
    await _at(
      machine.notificationBase + 2,
      DateTime.now().add(delay),
      t.snoozeTitle,
      t.snoozeBody(machine),
      machine,
      _Kind.nudge,
    );
  }

  Future<void> cancel(Machine machine) async {
    if (!_ready) return;
    for (final i in const [0, 1, 2, 4]) {
      await _plugin.cancel(id: machine.notificationBase + i);
    }
  }

  Future<void> _at(int id, DateTime when, String title, String body, Machine machine, _Kind kind) async {
    // One-off reminders only need the absolute point in time – scheduled
    // in UTC, the device's time zone doesn't matter.
    final at = tz.TZDateTime.from(when.toUtc(), tz.UTC);
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: at,
        notificationDetails: _details(machine, kind),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: machine.name,
      );
    } catch (e) {
      // Without the exact alarm permission: less precise, but still remind.
      debugPrint('Exact alarm not allowed, scheduling inexactly: $e');
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: at,
        notificationDetails: _details(machine, kind),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: machine.name,
      );
    }
  }
}

enum _Kind { soon, done, nudge }
