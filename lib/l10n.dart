import 'dart:ui' show Locale, PlatformDispatcher;

import 'l10n/de.dart';
import 'l10n/en.dart';
import 'l10n/es.dart';
import 'l10n/fr.dart';
import 'l10n/it.dart';
import 'l10n/nl.dart';
import 'l10n/pl.dart';
import 'l10n/pt.dart';
import 'models.dart';

/// All texts of the app. One file per language in `lib/l10n/`.
///
/// Deliberately without a code generator: the texts are also needed outside
/// widgets (notifications, quick start, “running” display), so there is one
/// global language [t], set at launch and whenever the system language changes.
///
/// To add a language, copy `lib/l10n/en.dart`, translate it and add the class
/// to [all]. The analyzer reports every text that is still missing; the other
/// places are listed in docs/DEVELOPMENT.md → “Languages”.
abstract class S {
  const S();

  static const all = <S>[En(), De(), Es(), Fr(), It(), Nl(), Pl(), Pt()];

  static List<Locale> get supportedLocales => [for (final s in all) Locale(s.code)];

  /// The first of the user's preferred languages that wa:sh speaks, otherwise English.
  static S forLocales(List<Locale>? preferred) {
    for (final l in preferred ?? const <Locale>[]) {
      if (l.languageCode == 'en' && l.countryCode == 'US') return const EnUs();
      for (final s in all) {
        if (s.code == l.languageCode) return s;
      }
    }
    return const En();
  }

  /// Language of the system or the one picked for the app (Android 13+, iOS).
  static S fromSystem() => forLocales(PlatformDispatcher.instance.locales);

  /// Language code, e.g. `en`.
  String get code;

  // ── Machines ──────────────────────────────────────────────
  String machine(Machine m);
  String verb(Machine m);
  String machineRunningTitle(Machine m);

  // ── Time ──────────────────────────────────────────────────
  String get hoursUnit;
  String get minutesUnit;
  String finishesAt(String clock);

  // ── Home screen ───────────────────────────────────────────
  String get homeDoneTitle;
  String get homeDoneBody;
  String get homeBothTitle;
  String get homeBothBody;
  String get homeOneTitle;
  String homeOneBody(bool washRunning);
  String get homeIdleTitle;
  String get homeIdleBody;
  String get tagSocks;
  String get tagTwo;
  String get myPrograms;
  String startMachine(Machine m);
  String machineDoneCollect(Machine m);
  String machineRunningFor(Machine m, int minutes);
  String get idle;
  String get start;
  String get done;
  String get collectExcl;

  /// Chip on a running tile – keep it short (about 14 characters).
  String runningChip(Machine m);

  /// In front of a time: “since 14:30”.
  String get since;

  /// In front of a time: “done 14:30”.
  String get doneAtLabel;

  // ── Step 1 ────────────────────────────────────────────────
  String alreadyRunning(Machine m);
  String get replaceTimer;
  String get keep;
  String get restart;
  String get customTime;
  String get startTitle;
  String get startBody;
  String get startTimer;
  String get changedMind;
  String get back;
  String get custom;
  String get pickTime;
  String get minus15;
  String get plus15;
  String get applyTime;

  // ── Step 2 ────────────────────────────────────────────────
  String get relaxTitle;
  String runningBody(Machine m, int lead);
  String get toOverview;
  String get alreadyDone;

  // ── Step 3 ────────────────────────────────────────────────
  String get basementTitle;
  String doneBody(Machine m);

  /// Followed by [justNow], [sinceMinutes] or [sinceHours].
  String get doneSpace;
  String get justNow;
  String sinceMinutes(int m);
  String sinceHours(int h, int m);
  String get onToDryer;
  String get onToDryerSub;
  String get collected;
  String get noTime;
  String get remind5;
  String get willRemind5;

  // ── Step indicator ────────────────────────────────────────
  String step(int n);
  String stepProgress(int n, int pct);

  // ── My programs ───────────────────────────────────────────
  String get twoFavourites;
  String get close;
  String get programsHint;
  String get save;
  String program(int n);
  String programMinus(int n);
  String programPlus(int n);
  String get notifications;
  String get notificationsSub;
  String get notificationsOpen;

  // ── Home Assistant ────────────────────────────────────────
  String get haPaired;
  String get haReachable;
  String get haAddress;
  String get haCode;
  String get haCodeHint;
  String get haPair;
  String get haTest;
  String get haUnpair;
  String haPairedWith(String name);
  String get haIntro;
  String get haErrNoAddress;
  String get haErrNoCode;
  String get haErrBadCode;
  String get haErrNoIntegration;
  String get haErrTooMany;
  String haErrStatus(int s);
  String get haErrUnexpected;
  String get haErrNotPaired;
  String get haErrRemoved;
  String get haErrUnreachable;
  String get haErrCert;
  String get haErrBadAddress;
  String haErrOther(Object e);

  // ── Notifications ─────────────────────────────────────────
  String get chRunning;
  String get chRunningDesc;
  String get chSoon;
  String get chSoonDesc;
  String get chDone;
  String get chDoneDesc;
  String get chNudge;
  String get chNudgeDesc;
  String groupDesc(Machine m);
  String get soonTitle;
  String soonBody(Machine m, int lead);
  String doneTitle(Machine m);
  String get doneNotifBody;
  String get nudgeTitle;
  List<String> get nudges;
  String get snoozeTitle;
  String snoozeBody(Machine m);

  // ── Quick start ───────────────────────────────────────────
  String shortcut(Machine m, String program);
  String startedSnack(String program, String clock);

  // ── Starter programs (new installations only, max. 18 characters) ──
  List<Program> defaultPrograms(Machine m);
}

/// Current language of the app, set from the system at launch.
S t = const En();
