import '../l10n.dart';
import '../models.dart';

/// English – also the fallback for every language wa:sh does not speak.
class En extends S {
  const En();

  @override
  String get code => 'en';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Washer'
      : 'Dryer';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Wash'
      : 'Dry';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Washer running'
      : 'Dryer running';

  // ── Time ──
  @override
  String get hoursUnit => 'h';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'done at $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'Done!\nCollect.';
  @override
  String get homeDoneBody => 'At least one machine is done – down to the basement.';
  @override
  String get homeBothTitle => 'All\nrunning.';
  @override
  String get homeBothBody => 'Washer and dryer are both spinning – we keep an eye on both.';
  @override
  String get homeOneTitle => 'One\nrunning.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'The dryer is still free – start it too?'
      : 'The washer is still free.';
  @override
  String get homeIdleTitle => 'Laundry\nday?';
  @override
  String get homeIdleBody => 'Nothing\'s running. Start a load – we\'ll remind you before it\'s done.';
  @override
  String get tagSocks => 'No sock left behind.';
  @override
  String get tagTwo => 'Two machines, zero stress.';
  @override
  String get myPrograms => 'My programs';
  @override
  String startMachine(Machine m) => m == Machine.wash
      ? 'Start washer'
      : 'Start dryer';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} done – collect';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} running, $minutes minutes left';
  @override
  String get idle => 'free';
  @override
  String get start => 'Start';
  @override
  String get done => 'Done';
  @override
  String get collectExcl => 'collect!';
  @override
  String runningChip(Machine m) => '${machine(m)} running';
  @override
  String get since => 'since ';
  @override
  String get doneAtLabel => 'done ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} is already running';
  @override
  String get replaceTimer => 'The running timer will be replaced.';
  @override
  String get keep => 'Keep';
  @override
  String get restart => 'Restart';
  @override
  String get customTime => 'Custom time';
  @override
  String get startTitle => 'Start\nLaundry';
  @override
  String get startBody => 'Pick **your program** or set a custom time – we\'ll keep an eye on it for you.';
  @override
  String get startTimer => 'Start timer';
  @override
  String get changedMind => 'Changed your mind?';
  @override
  String get back => 'Back';
  @override
  String get custom => 'Custom';
  @override
  String get pickTime => 'Pick time';
  @override
  String get minus15 => '15 minutes less';
  @override
  String get plus15 => '15 minutes more';
  @override
  String get applyTime => 'Use this time';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Stay\nCalm';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Your laundry is doing its laps. We\'ll **remind you $lead minutes before** – no need to check the basement.'
      : 'The dryer is busy blowing. We\'ll **remind you $lead minutes before** – no need to check the basement.';
  @override
  String get toOverview => 'Overview';
  @override
  String get alreadyDone => 'Already done';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Down to the\nBasement';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Your laundry is **done**. Get it out before the neighbour borrows your favourite socks.'
      : 'The dryer is **done**. Get it out before the neighbour borrows your favourite socks.';
  @override
  String get doneSpace => 'Done ';
  @override
  String get justNow => 'just now';
  @override
  String sinceMinutes(int m) => 'for $m min';
  @override
  String sinceHours(int h, int m) => 'for ${h}h $m min';
  @override
  String get onToDryer => 'On to the dryer';
  @override
  String get onToDryerSub => 'Start the dryer timer right away';
  @override
  String get collected => 'Collected';
  @override
  String get noTime => 'No time right now?';
  @override
  String get remind5 => 'Remind me in 5 min';
  @override
  String get willRemind5 => 'I\'ll remind you in 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Step $n of 3';
  @override
  String stepProgress(int n, int pct) => 'Step $n of 3, $pct percent done';

  // ── My programs ──
  @override
  String get twoFavourites => 'Two favourites per machine';
  @override
  String get close => 'Close';
  @override
  String get programsHint => 'Your programs show up right away when starting. For everything else there’s “Custom time”.';
  @override
  String get save => 'Save';
  @override
  String program(int n) => 'Program $n';
  @override
  String programMinus(int n) => 'Program $n: 5 minutes less';
  @override
  String programPlus(int n) => 'Program $n: 5 minutes more';
  @override
  String get notifications => 'Notifications';
  @override
  String get notificationsSub => 'Adjust per machine';
  @override
  String get notificationsOpen => 'Open notifications in system settings';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Paired';
  @override
  String get haReachable => 'Reachable';
  @override
  String get haAddress => 'Address';
  @override
  String get haCode => 'Pairing code';
  @override
  String get haCodeHint => 'e.g. K7Q-2M9';
  @override
  String get haPair => 'Pair';
  @override
  String get haTest => 'Test connection';
  @override
  String get haUnpair => 'Unpair';
  @override
  String haPairedWith(String name) => 'Paired with “$name”';
  @override
  String get haIntro => 'Optional: In Home Assistant choose “Add integration → wa:sh”, then enter the code here.';
  @override
  String get haErrNoAddress => 'Enter the address';
  @override
  String get haErrNoCode => 'Enter the code from Home Assistant';
  @override
  String get haErrBadCode => 'Code invalid or expired';
  @override
  String get haErrNoIntegration => 'wa:sh integration not found in HA';
  @override
  String get haErrTooMany => 'Too many attempts – wait a moment';
  @override
  String haErrStatus(int s) => 'HA responded with status $s';
  @override
  String get haErrUnexpected => 'Unexpected response from HA';
  @override
  String get haErrNotPaired => 'Not paired yet';
  @override
  String get haErrRemoved => 'Pairing removed in HA – pair again';
  @override
  String get haErrUnreachable => 'HA not reachable';
  @override
  String get haErrCert => 'Certificate problem (https)';
  @override
  String get haErrBadAddress => 'Invalid address';
  @override
  String haErrOther(Object e) => 'Error: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'Running';
  @override
  String get chRunningDesc => 'Persistent display with time left and progress.';
  @override
  String get chSoon => 'Almost done';
  @override
  String get chSoonDesc => '10 minutes before the end – time to head down.';
  @override
  String get chDone => 'Done';
  @override
  String get chDoneDesc => 'When the machine is done.';
  @override
  String get chNudge => 'Nudges';
  @override
  String get chNudgeDesc => '“Remind me again” and “Not collected yet?”.';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Everything about the washer.'
      : 'Everything about the dryer.';
  @override
  String get soonTitle => 'Almost done';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: $lead minutes left – time to head to the basement.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'Laundry is done'
      : 'Dryer is done';
  @override
  String get doneNotifBody => 'Down to the basement – before the neighbour borrows your favourite socks.';
  @override
  String get nudgeTitle => 'Not collected yet?';
  @override
  List<String> get nudges => const [
        'Your socks are starting to feel lonely.',
        'The basement called: your laundry is waiting.',
        'The neighbours are eyeing the machine already.',
        'Fresh laundry only stays fresh if it comes out.',
        'Quick trip to the basement? Your laundry will be glad.',
      ];
  @override
  String get snoozeTitle => 'Still down there?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: your laundry is still waiting for you.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? 'Wash $program'
      : 'Dry $program';
  @override
  String startedSnack(String program, String clock) => '$program running – done at $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Colours 40°', 105), Program('Towels 60°', 130)],
        Machine.dry => const [Program('Cotton', 100), Program('Easy care', 60)],
      };
}

/// US English: American spelling and typical US programs (no wash temperatures,
/// shorter cycles).
class EnUs extends En {
  const EnUs();

  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Your laundry is **done**. Get it out before the neighbor borrows your favorite socks.'
      : 'The dryer is **done**. Get it out before the neighbor borrows your favorite socks.';

  @override
  String get twoFavourites => 'Two favorites per machine';

  @override
  String get doneNotifBody => 'Down to the basement – before the neighbor borrows your favorite socks.';

  @override
  List<String> get nudges => const [
        'Your socks are starting to feel lonely.',
        'The basement called: your laundry is waiting.',
        'The neighbors are eyeing the machine already.',
        'Fresh laundry only stays fresh if it comes out.',
        'Quick trip to the basement? Your laundry will be glad.',
      ];

  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Normal', 55), Program('Towels', 70)],
        Machine.dry => const [Program('Cotton', 60), Program('Delicates', 35)],
      };
}
