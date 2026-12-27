import '../l10n.dart';
import '../models.dart';

/// Deutsch.
class De extends S {
  const De();

  @override
  String get code => 'de';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Waschmaschine'
      : 'Trockner';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Waschen'
      : 'Trocknen';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Wäsche läuft'
      : 'Trockner läuft';

  // ── Time ──
  @override
  String get hoursUnit => 'Std';
  @override
  String get minutesUnit => 'Min';
  @override
  String finishesAt(String clock) => 'fertig um $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'Fertig!\nAbholen.';
  @override
  String get homeDoneBody => 'Mindestens eine Maschine ist durch – ab in den Keller.';
  @override
  String get homeBothTitle => 'Alles\nläuft.';
  @override
  String get homeBothBody => 'Waschmaschine und Trockner drehen gleichzeitig – wir behalten beide im Blick.';
  @override
  String get homeOneTitle => 'Eins\nläuft.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'Der Trockner ist noch frei – soll er gleich mit?'
      : 'Die Waschmaschine ist noch frei.';
  @override
  String get homeIdleTitle => 'Heute\nWaschtag?';
  @override
  String get homeIdleBody => 'Gerade läuft nichts. Starte eine Ladung – wir erinnern dich, bevor sie fertig ist.';
  @override
  String get tagSocks => 'Keine Socke bleibt zurück.';
  @override
  String get tagTwo => 'Zwei Maschinen, null Stress.';
  @override
  String get myPrograms => 'Meine Programme';
  @override
  String startMachine(Machine m) => '${machine(m)} starten';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} fertig – abholen';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} läuft, noch $minutes Minuten';
  @override
  String get idle => 'frei';
  @override
  String get start => 'Starten';
  @override
  String get done => 'Fertig';
  @override
  String get collectExcl => 'abholen!';
  @override
  String runningChip(Machine m) => m == Machine.wash
      ? 'Wäsche läuft'
      : 'Trockner läuft';
  @override
  String get since => 'seit ';
  @override
  String get doneAtLabel => 'fertig ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} läuft schon';
  @override
  String get replaceTimer => 'Der laufende Timer wird ersetzt.';
  @override
  String get keep => 'Behalten';
  @override
  String get restart => 'Neu starten';
  @override
  String get customTime => 'Eigene Zeit';
  @override
  String get startTitle => 'Wäsche\nStarten';
  @override
  String get startBody => 'Wähle **dein Programm** oder stell eine eigene Zeit ein – wir behalten sie für dich im Blick.';
  @override
  String get startTimer => 'Timer starten';
  @override
  String get changedMind => 'Doch nicht?';
  @override
  String get back => 'Zurück';
  @override
  String get custom => 'Eigene';
  @override
  String get pickTime => 'Zeit wählen';
  @override
  String get minus15 => '15 Minuten weniger';
  @override
  String get plus15 => '15 Minuten mehr';
  @override
  String get applyTime => 'Zeit übernehmen';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Ruhig\nBleiben';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Deine Wäsche dreht ihre Runden. Wir **erinnern dich $lead Minuten vorher** – du musst nicht in den Keller schauen.'
      : 'Der Trockner pustet fleißig. Wir **erinnern dich $lead Minuten vorher** – du musst nicht in den Keller schauen.';
  @override
  String get toOverview => 'Zur Übersicht';
  @override
  String get alreadyDone => 'Schon fertig';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Ab in den\nKeller';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Deine Wäsche ist **fertig**. Hol sie raus, bevor sich der Nachbar deine Lieblingssocken ausleiht.'
      : 'Der Trockner ist **fertig**. Hol sie raus, bevor sich der Nachbar deine Lieblingssocken ausleiht.';
  @override
  String get doneSpace => 'Fertig ';
  @override
  String get justNow => 'gerade eben';
  @override
  String sinceMinutes(int m) => 'seit $m Min';
  @override
  String sinceHours(int h, int m) => 'seit $h Std $m Min';
  @override
  String get onToDryer => 'Weiter in den Trockner';
  @override
  String get onToDryerSub => 'Trockner-Timer gleich mitstarten';
  @override
  String get collected => 'Abgeholt';
  @override
  String get noTime => 'Gerade keine Zeit?';
  @override
  String get remind5 => 'In 5 Min erinnern';
  @override
  String get willRemind5 => 'Erinnere dich in 5 Min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Schritt $n von 3';
  @override
  String stepProgress(int n, int pct) => 'Schritt $n von 3, $pct Prozent geschafft';

  // ── My programs ──
  @override
  String get twoFavourites => 'Zwei Favoriten pro Maschine';
  @override
  String get close => 'Schließen';
  @override
  String get programsHint => 'Die Programme erscheinen beim Starten direkt zur Auswahl. Für alles andere gibt’s „Eigene Zeit“.';
  @override
  String get save => 'Speichern';
  @override
  String program(int n) => 'Programm $n';
  @override
  String programMinus(int n) => 'Programm $n: 5 Minuten weniger';
  @override
  String programPlus(int n) => 'Programm $n: 5 Minuten mehr';
  @override
  String get notifications => 'Benachrichtigungen';
  @override
  String get notificationsSub => 'Pro Maschine einzeln einstellen';
  @override
  String get notificationsOpen => 'Benachrichtigungen in den Systemeinstellungen öffnen';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Gekoppelt';
  @override
  String get haReachable => 'Erreichbar';
  @override
  String get haAddress => 'Adresse';
  @override
  String get haCode => 'Kopplungscode';
  @override
  String get haCodeHint => 'z. B. K7Q-2M9';
  @override
  String get haPair => 'Koppeln';
  @override
  String get haTest => 'Verbindung testen';
  @override
  String get haUnpair => 'Trennen';
  @override
  String haPairedWith(String name) => 'Gekoppelt mit „$name“';
  @override
  String get haIntro => 'Optional: In Home Assistant „Integration hinzufügen → wa:sh“ wählen, dann hier den Code eingeben.';
  @override
  String get haErrNoAddress => 'Adresse eintragen';
  @override
  String get haErrNoCode => 'Code aus Home Assistant eintragen';
  @override
  String get haErrBadCode => 'Code ungültig oder abgelaufen';
  @override
  String get haErrNoIntegration => 'wa:sh-Integration in HA nicht gefunden';
  @override
  String get haErrTooMany => 'Zu viele Versuche – kurz warten';
  @override
  String haErrStatus(int s) => 'HA antwortet mit Status $s';
  @override
  String get haErrUnexpected => 'Unerwartete Antwort von HA';
  @override
  String get haErrNotPaired => 'Noch nicht gekoppelt';
  @override
  String get haErrRemoved => 'Kopplung in HA gelöscht – neu koppeln';
  @override
  String get haErrUnreachable => 'HA nicht erreichbar';
  @override
  String get haErrCert => 'Zertifikat-Problem (https)';
  @override
  String get haErrBadAddress => 'Adresse ungültig';
  @override
  String haErrOther(Object e) => 'Fehler: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'Läuft gerade';
  @override
  String get chRunningDesc => 'Dauerhafte Anzeige mit Restzeit und Fortschritt.';
  @override
  String get chSoon => 'Gleich fertig';
  @override
  String get chSoonDesc => '10 Minuten vor Ende – Zeit, sich auf den Weg zu machen.';
  @override
  String get chDone => 'Fertig';
  @override
  String get chDoneDesc => 'Wenn die Maschine fertig ist.';
  @override
  String get chNudge => 'Nachhaken';
  @override
  String get chNudgeDesc => '„Nochmal erinnern“ und „Noch nicht abgeholt?“.';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Alles rund um die Waschmaschine.'
      : 'Alles rund um den Trockner.';
  @override
  String get soonTitle => 'Gleich fertig';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: noch $lead Minuten – mach dich langsam auf in den Keller.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'Wäsche ist fertig'
      : 'Trockner ist fertig';
  @override
  String get doneNotifBody => 'Ab in den Keller – bevor sich der Nachbar deine Lieblingssocken ausleiht.';
  @override
  String get nudgeTitle => 'Noch nicht abgeholt?';
  @override
  List<String> get nudges => const [
        'Deine Socken fühlen sich langsam einsam.',
        'Der Keller hat angerufen: Deine Wäsche wartet.',
        'Die Nachbarn schielen schon auf die Maschine.',
        'Frisch gewaschen bleibt nur frisch, wenn sie rauskommt.',
        'Kurzer Ausflug in den Keller? Deine Wäsche freut sich.',
      ];
  @override
  String get snoozeTitle => 'Noch da unten?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: Deine Wäsche wartet noch auf dich.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? '$program waschen'
      : '$program trocknen';
  @override
  String startedSnack(String program, String clock) => '$program läuft – fertig um $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Bunt 40°', 105), Program('Handtücher 60°', 130)],
        Machine.dry => const [Program('Baumwolle', 100), Program('Pflegeleicht', 60)],
      };
}
