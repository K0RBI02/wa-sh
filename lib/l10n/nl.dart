import '../l10n.dart';
import '../models.dart';

/// Nederlands.
class Nl extends S {
  const Nl();

  @override
  String get code => 'nl';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Wasmachine'
      : 'Droger';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Wassen'
      : 'Drogen';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Wasmachine draait'
      : 'Droger draait';

  // ── Time ──
  @override
  String get hoursUnit => 'u';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'klaar om $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'Klaar!\nOphalen.';
  @override
  String get homeDoneBody => 'Minstens één machine is klaar – tijd om je was te halen.';
  @override
  String get homeBothTitle => 'Alles\ndraait.';
  @override
  String get homeBothBody => 'Wasmachine en droger draaien tegelijk – wij houden ze allebei in de gaten.';
  @override
  String get homeOneTitle => 'Eén\ndraait.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'De droger is nog vrij. Meteen ook aanzetten?'
      : 'De wasmachine is nog vrij.';
  @override
  String get homeIdleTitle => 'Vandaag\nwasdag?';
  @override
  String get homeIdleBody => 'Er draait nu niets. Start een was – we waarschuwen je voordat hij klaar is.';
  @override
  String get tagSocks => 'Geen sok blijft achter.';
  @override
  String get tagTwo => 'Twee machines, nul stress.';
  @override
  String get myPrograms => 'Mijn programma’s';
  @override
  String startMachine(Machine m) => '${machine(m)} starten';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} klaar – ophalen';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} draait, nog $minutes minuten';
  @override
  String get idle => 'vrij';
  @override
  String get start => 'Starten';
  @override
  String get done => 'Klaar';
  @override
  String get collectExcl => 'ophalen!';
  @override
  String runningChip(Machine m) => m == Machine.wash
      ? 'Was draait'
      : 'Droger draait';
  @override
  String get since => 'sinds ';
  @override
  String get doneAtLabel => 'klaar ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} draait al';
  @override
  String get replaceTimer => 'De lopende timer wordt vervangen.';
  @override
  String get keep => 'Behouden';
  @override
  String get restart => 'Opnieuw starten';
  @override
  String get customTime => 'Eigen tijd';
  @override
  String get startTitle => 'Was\nstarten';
  @override
  String get startBody => 'Kies **je programma** of stel een eigen tijd in – wij houden het voor je in de gaten.';
  @override
  String get startTimer => 'Timer starten';
  @override
  String get changedMind => 'Toch niet?';
  @override
  String get back => 'Terug';
  @override
  String get custom => 'Eigen';
  @override
  String get pickTime => 'Kies tijd';
  @override
  String get minus15 => '15 minuten minder';
  @override
  String get plus15 => '15 minuten meer';
  @override
  String get applyTime => 'Deze tijd gebruiken';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Rustig\nblijven';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Je was draait zijn rondjes. We **waarschuwen je $lead minuten van tevoren** – je hoeft niet te gaan kijken.'
      : 'De droger blaast er lustig op los. We **waarschuwen je $lead minuten van tevoren** – je hoeft niet te gaan kijken.';
  @override
  String get toOverview => 'Overzicht';
  @override
  String get alreadyDone => 'Al klaar';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Haal je\nwas op';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Je was is **klaar**. Haal hem eruit voordat de buurman je favoriete sokken leent.'
      : 'De droger is **klaar**. Haal hem leeg voordat de buurman je favoriete sokken leent.';
  @override
  String get doneSpace => 'Klaar ';
  @override
  String get justNow => 'zojuist';
  @override
  String sinceMinutes(int m) => 'sinds $m min';
  @override
  String sinceHours(int h, int m) => 'sinds $h u $m min';
  @override
  String get onToDryer => 'Door naar de droger';
  @override
  String get onToDryerSub => 'Meteen de drogertimer starten';
  @override
  String get collected => 'Opgehaald';
  @override
  String get noTime => 'Nu geen tijd?';
  @override
  String get remind5 => 'Herinner over 5 min';
  @override
  String get willRemind5 => 'Ik herinner je over 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Stap $n van 3';
  @override
  String stepProgress(int n, int pct) => 'Stap $n van 3, $pct procent klaar';

  // ── My programs ──
  @override
  String get twoFavourites => 'Twee favorieten per machine';
  @override
  String get close => 'Sluiten';
  @override
  String get programsHint => 'Je programma’s staan bij het starten meteen klaar. Voor al het andere is er ‘Eigen tijd’.';
  @override
  String get save => 'Opslaan';
  @override
  String program(int n) => 'Programma $n';
  @override
  String programMinus(int n) => 'Programma $n: 5 minuten minder';
  @override
  String programPlus(int n) => 'Programma $n: 5 minuten meer';
  @override
  String get notifications => 'Meldingen';
  @override
  String get notificationsSub => 'Per machine instelbaar';
  @override
  String get notificationsOpen => 'Meldingen openen in de systeeminstellingen';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Gekoppeld';
  @override
  String get haReachable => 'Bereikbaar';
  @override
  String get haAddress => 'Adres';
  @override
  String get haCode => 'Koppelcode';
  @override
  String get haCodeHint => 'bijv. K7Q-2M9';
  @override
  String get haPair => 'Koppelen';
  @override
  String get haTest => 'Verbinding testen';
  @override
  String get haUnpair => 'Ontkoppelen';
  @override
  String haPairedWith(String name) => 'Gekoppeld met ‘$name’';
  @override
  String get haIntro => 'Optioneel: kies in Home Assistant ‘Integratie toevoegen → wa:sh’ en vul de code hier in.';
  @override
  String get haErrNoAddress => 'Vul het adres in';
  @override
  String get haErrNoCode => 'Vul de code uit Home Assistant in';
  @override
  String get haErrBadCode => 'Code ongeldig of verlopen';
  @override
  String get haErrNoIntegration => 'wa:sh-integratie niet gevonden in HA';
  @override
  String get haErrTooMany => 'Te veel pogingen – wacht even';
  @override
  String haErrStatus(int s) => 'HA antwoordt met status $s';
  @override
  String get haErrUnexpected => 'Onverwacht antwoord van HA';
  @override
  String get haErrNotPaired => 'Nog niet gekoppeld';
  @override
  String get haErrRemoved => 'Koppeling verwijderd in HA – koppel opnieuw';
  @override
  String get haErrUnreachable => 'HA niet bereikbaar';
  @override
  String get haErrCert => 'Certificaatprobleem (https)';
  @override
  String get haErrBadAddress => 'Ongeldig adres';
  @override
  String haErrOther(Object e) => 'Fout: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'Draait nu';
  @override
  String get chRunningDesc => 'Vaste melding met resterende tijd en voortgang.';
  @override
  String get chSoon => 'Bijna klaar';
  @override
  String get chSoonDesc => '10 minuten voor het einde – tijd om op pad te gaan.';
  @override
  String get chDone => 'Klaar';
  @override
  String get chDoneDesc => 'Als de machine klaar is.';
  @override
  String get chNudge => 'Aansporingen';
  @override
  String get chNudgeDesc => '‘Herinner me nog eens’ en ‘Nog niet opgehaald?’.';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Alles over de wasmachine.'
      : 'Alles over de droger.';
  @override
  String get soonTitle => 'Bijna klaar';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: nog $lead minuten – maak je klaar om te gaan.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'De was is klaar'
      : 'De droger is klaar';
  @override
  String get doneNotifBody => 'Haal hem op voordat de buurman je favoriete sokken leent.';
  @override
  String get nudgeTitle => 'Nog niet opgehaald?';
  @override
  List<String> get nudges => const [
        'Je sokken beginnen zich eenzaam te voelen.',
        'Het washok heeft gebeld: je was wacht.',
        'De buren loeren al naar de machine.',
        'Schone was blijft alleen fris als hij eruit komt.',
        'Even naar het washok? Je was zal blij zijn.',
      ];
  @override
  String get snoozeTitle => 'Ligt hij er nog?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: je was wacht nog steeds op je.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? '$program wassen'
      : '$program drogen';
  @override
  String startedSnack(String program, String clock) => '$program draait – klaar om $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Bont 40°', 105), Program('Handdoeken 60°', 130)],
        Machine.dry => const [Program('Katoen', 100), Program('Synthetisch', 60)],
      };
}
