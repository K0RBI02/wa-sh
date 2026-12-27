import '../l10n.dart';
import '../models.dart';

/// Italiano.
class It extends S {
  const It();

  @override
  String get code => 'it';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Lavatrice'
      : 'Asciugatrice';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Lavare'
      : 'Asciugare';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Lavatrice in funzione'
      : 'Asciugatrice in funzione';

  // ── Time ──
  @override
  String get hoursUnit => 'h';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'finisce alle $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'Finito!\nDa ritirare.';
  @override
  String get homeDoneBody => 'Almeno una macchina ha finito: vai a prendere il bucato.';
  @override
  String get homeBothTitle => 'Tutto\nin moto.';
  @override
  String get homeBothBody => 'Lavatrice e asciugatrice girano insieme: le teniamo d’occhio entrambe.';
  @override
  String get homeOneTitle => 'Una\nin moto.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'L’asciugatrice è ancora libera. Avviamo anche quella?'
      : 'La lavatrice è ancora libera.';
  @override
  String get homeIdleTitle => 'Giorno di\nbucato?';
  @override
  String get homeIdleBody => 'Adesso non gira niente. Avvia un carico: ti avvisiamo prima che finisca.';
  @override
  String get tagSocks => 'Nessun calzino resta indietro.';
  @override
  String get tagTwo => 'Due macchine, zero stress.';
  @override
  String get myPrograms => 'I miei programmi';
  @override
  String startMachine(Machine m) => 'Avvia ${machine(m).toLowerCase()}';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} finita: da ritirare';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} in funzione, ancora $minutes minuti';
  @override
  String get idle => 'libera';
  @override
  String get start => 'Avvia';
  @override
  String get done => 'Finito';
  @override
  String get collectExcl => 'da ritirare!';
  @override
  String runningChip(Machine m) => 'In funzione';
  @override
  String get since => 'dalle ';
  @override
  String get doneAtLabel => 'fine ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} già in funzione';
  @override
  String get replaceTimer => 'Il timer in corso verrà sostituito.';
  @override
  String get keep => 'Mantieni';
  @override
  String get restart => 'Riavvia';
  @override
  String get customTime => 'Tempo a scelta';
  @override
  String get startTitle => 'Avvia il\nbucato';
  @override
  String get startBody => 'Scegli **il tuo programma** o imposta un tempo a scelta: ci pensiamo noi a tenerlo d’occhio.';
  @override
  String get startTimer => 'Avvia timer';
  @override
  String get changedMind => 'Ripensamenti?';
  @override
  String get back => 'Indietro';
  @override
  String get custom => 'A scelta';
  @override
  String get pickTime => 'Scegli';
  @override
  String get minus15 => '15 minuti in meno';
  @override
  String get plus15 => '15 minuti in più';
  @override
  String get applyTime => 'Usa questo tempo';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Con\ncalma';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Il tuo bucato sta facendo i suoi giri. Ti **avvisiamo $lead minuti prima**: non serve scendere a controllare.'
      : 'L’asciugatrice soffia a tutta forza. Ti **avvisiamo $lead minuti prima**: non serve scendere a controllare.';
  @override
  String get toOverview => 'Panoramica';
  @override
  String get alreadyDone => 'Già finito';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Ritira il\nbucato';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Il tuo bucato è **pronto**. Tiralo fuori prima che il vicino prenda in prestito i tuoi calzini preferiti.'
      : 'L’asciugatrice ha **finito**. Svuotala prima che il vicino prenda in prestito i tuoi calzini preferiti.';
  @override
  String get doneSpace => 'Finito ';
  @override
  String get justNow => 'proprio ora';
  @override
  String sinceMinutes(int m) => 'da $m min';
  @override
  String sinceHours(int h, int m) => 'da $h h $m min';
  @override
  String get onToDryer => 'E ora in asciugatrice';
  @override
  String get onToDryerSub => 'Avvia subito il timer dell’asciugatrice';
  @override
  String get collected => 'Ritirato';
  @override
  String get noTime => 'Ora non puoi?';
  @override
  String get remind5 => 'Ricordamelo tra 5 min';
  @override
  String get willRemind5 => 'Te lo ricordo tra 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Passo $n di 3';
  @override
  String stepProgress(int n, int pct) => 'Passo $n di 3, completato al $pct per cento';

  // ── My programs ──
  @override
  String get twoFavourites => 'Due preferiti per macchina';
  @override
  String get close => 'Chiudi';
  @override
  String get programsHint => 'I tuoi programmi compaiono subito all’avvio. Per tutto il resto c’è “Tempo a scelta”.';
  @override
  String get save => 'Salva';
  @override
  String program(int n) => 'Programma $n';
  @override
  String programMinus(int n) => 'Programma $n: 5 minuti in meno';
  @override
  String programPlus(int n) => 'Programma $n: 5 minuti in più';
  @override
  String get notifications => 'Notifiche';
  @override
  String get notificationsSub => 'Regolabili per ogni macchina';
  @override
  String get notificationsOpen => 'Apri le notifiche nelle impostazioni di sistema';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Associato';
  @override
  String get haReachable => 'Raggiungibile';
  @override
  String get haAddress => 'Indirizzo';
  @override
  String get haCode => 'Codice di associazione';
  @override
  String get haCodeHint => 'ad es. K7Q-2M9';
  @override
  String get haPair => 'Associa';
  @override
  String get haTest => 'Prova connessione';
  @override
  String get haUnpair => 'Dissocia';
  @override
  String haPairedWith(String name) => 'Associato a “$name”';
  @override
  String get haIntro => 'Facoltativo: in Home Assistant scegli “Aggiungi integrazione → wa:sh”, poi inserisci qui il codice.';
  @override
  String get haErrNoAddress => 'Inserisci l’indirizzo';
  @override
  String get haErrNoCode => 'Inserisci il codice di Home Assistant';
  @override
  String get haErrBadCode => 'Codice non valido o scaduto';
  @override
  String get haErrNoIntegration => 'Integrazione wa:sh non trovata in HA';
  @override
  String get haErrTooMany => 'Troppi tentativi: attendi un momento';
  @override
  String haErrStatus(int s) => 'HA risponde con lo stato $s';
  @override
  String get haErrUnexpected => 'Risposta inattesa da HA';
  @override
  String get haErrNotPaired => 'Non ancora associato';
  @override
  String get haErrRemoved => 'Associazione rimossa in HA: associa di nuovo';
  @override
  String get haErrUnreachable => 'HA non raggiungibile';
  @override
  String get haErrCert => 'Problema di certificato (https)';
  @override
  String get haErrBadAddress => 'Indirizzo non valido';
  @override
  String haErrOther(Object e) => 'Errore: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'In funzione';
  @override
  String get chRunningDesc => 'Avviso fisso con tempo rimanente e avanzamento.';
  @override
  String get chSoon => 'Quasi finito';
  @override
  String get chSoonDesc => '10 minuti prima della fine: è ora di avviarsi.';
  @override
  String get chDone => 'Finito';
  @override
  String get chDoneDesc => 'Quando la macchina ha finito.';
  @override
  String get chNudge => 'Solleciti';
  @override
  String get chNudgeDesc => '“Ricordamelo” e “Non ancora ritirato?”.';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Tutto sulla lavatrice.'
      : 'Tutto sull’asciugatrice.';
  @override
  String get soonTitle => 'Quasi finito';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: ancora $lead minuti, preparati a scendere.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'Il bucato è pronto'
      : 'L’asciugatrice ha finito';
  @override
  String get doneNotifBody => 'Vai a prenderlo prima che il vicino prenda in prestito i tuoi calzini preferiti.';
  @override
  String get nudgeTitle => 'Non ancora ritirato?';
  @override
  List<String> get nudges => const [
        'I tuoi calzini cominciano a sentirsi soli.',
        'Ha chiamato la lavanderia: il tuo bucato aspetta.',
        'I vicini stanno già puntando la macchina.',
        'Il bucato resta fresco solo se lo tiri fuori.',
        'Un salto in lavanderia? Il tuo bucato ne sarà felice.',
      ];
  @override
  String get snoozeTitle => 'Ancora lì?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: il tuo bucato ti aspetta ancora.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? 'Lava: $program'
      : 'Asciuga: $program';
  @override
  String startedSnack(String program, String clock) => '$program in funzione: finisce alle $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Colorati 40°', 105), Program('Asciugamani 60°', 130)],
        Machine.dry => const [Program('Cotone', 100), Program('Sintetici', 60)],
      };
}
