import '../l10n.dart';
import '../models.dart';

/// Français.
class Fr extends S {
  const Fr();

  @override
  String get code => 'fr';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Lave-linge'
      : 'Sèche-linge';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Laver'
      : 'Sécher';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Lave-linge en marche'
      : 'Sèche-linge en marche';

  // ── Time ──
  @override
  String get hoursUnit => 'h';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'fini à $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'C’est fini !\nÀ récupérer.';
  @override
  String get homeDoneBody => 'Au moins une machine a terminé : va chercher ton linge.';
  @override
  String get homeBothTitle => 'Tout\ntourne.';
  @override
  String get homeBothBody => 'Lave-linge et sèche-linge tournent en même temps, on surveille les deux.';
  @override
  String get homeOneTitle => 'Ça\ntourne.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'Le sèche-linge est encore libre. On le lance aussi ?'
      : 'Le lave-linge est encore libre.';
  @override
  String get homeIdleTitle => 'Jour de\nlessive ?';
  @override
  String get homeIdleBody => 'Rien ne tourne pour l’instant. Lance une machine, on te prévient avant la fin.';
  @override
  String get tagSocks => 'Aucune chaussette oubliée.';
  @override
  String get tagTwo => 'Deux machines, zéro stress.';
  @override
  String get myPrograms => 'Mes programmes';
  @override
  String startMachine(Machine m) => 'Lancer le ${machine(m).toLowerCase()}';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} terminé : à récupérer';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} en marche, encore $minutes minutes';
  @override
  String get idle => 'libre';
  @override
  String get start => 'Lancer';
  @override
  String get done => 'Fini';
  @override
  String get collectExcl => 'à récupérer !';
  @override
  String runningChip(Machine m) => 'En marche';
  @override
  String get since => 'depuis ';
  @override
  String get doneAtLabel => 'fin ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} déjà en marche';
  @override
  String get replaceTimer => 'Le minuteur en cours sera remplacé.';
  @override
  String get keep => 'Garder';
  @override
  String get restart => 'Relancer';
  @override
  String get customTime => 'Durée libre';
  @override
  String get startTitle => 'Lancer\nle linge';
  @override
  String get startBody => 'Choisis **ton programme** ou règle une durée libre, on garde l’œil dessus pour toi.';
  @override
  String get startTimer => 'Démarrer';
  @override
  String get changedMind => 'Finalement non ?';
  @override
  String get back => 'Retour';
  @override
  String get custom => 'Libre';
  @override
  String get pickTime => 'Choisir';
  @override
  String get minus15 => '15 minutes de moins';
  @override
  String get plus15 => '15 minutes de plus';
  @override
  String get applyTime => 'Utiliser cette durée';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Reste\nzen';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Ton linge fait ses tours. On te **prévient $lead minutes avant**, pas besoin de descendre vérifier.'
      : 'Le sèche-linge souffle à fond. On te **prévient $lead minutes avant**, pas besoin de descendre vérifier.';
  @override
  String get toOverview => 'Accueil';
  @override
  String get alreadyDone => 'Déjà fini';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Va chercher\nton linge';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Ton linge est **prêt**. Sors-le avant que le voisin n’emprunte tes chaussettes préférées.'
      : 'Le sèche-linge a **terminé**. Vide-le avant que le voisin n’emprunte tes chaussettes préférées.';
  @override
  String get doneSpace => 'Fini ';
  @override
  String get justNow => 'à l’instant';
  @override
  String sinceMinutes(int m) => 'depuis $m min';
  @override
  String sinceHours(int h, int m) => 'depuis $h h $m min';
  @override
  String get onToDryer => 'Et hop, au sèche-linge';
  @override
  String get onToDryerSub => 'Lancer tout de suite son minuteur';
  @override
  String get collected => 'Récupéré';
  @override
  String get noTime => 'Pas le temps ?';
  @override
  String get remind5 => 'Rappel dans 5 min';
  @override
  String get willRemind5 => 'Je te rappelle dans 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Étape $n sur 3';
  @override
  String stepProgress(int n, int pct) => 'Étape $n sur 3, $pct pour cent terminés';

  // ── My programs ──
  @override
  String get twoFavourites => 'Deux favoris par machine';
  @override
  String get close => 'Fermer';
  @override
  String get programsHint => 'Tes programmes s’affichent directement au lancement. Pour tout le reste, il y a « Durée libre ».';
  @override
  String get save => 'Enregistrer';
  @override
  String program(int n) => 'Programme $n';
  @override
  String programMinus(int n) => 'Programme $n : 5 minutes de moins';
  @override
  String programPlus(int n) => 'Programme $n : 5 minutes de plus';
  @override
  String get notifications => 'Notifications';
  @override
  String get notificationsSub => 'Réglables par machine';
  @override
  String get notificationsOpen => 'Ouvrir les notifications dans les réglages du système';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Associé';
  @override
  String get haReachable => 'Joignable';
  @override
  String get haAddress => 'Adresse';
  @override
  String get haCode => 'Code d’association';
  @override
  String get haCodeHint => 'p. ex. K7Q-2M9';
  @override
  String get haPair => 'Associer';
  @override
  String get haTest => 'Tester la connexion';
  @override
  String get haUnpair => 'Dissocier';
  @override
  String haPairedWith(String name) => 'Associé à « $name »';
  @override
  String get haIntro => 'Facultatif : dans Home Assistant, choisis « Ajouter une intégration → wa:sh », puis saisis le code ici.';
  @override
  String get haErrNoAddress => 'Saisis l’adresse';
  @override
  String get haErrNoCode => 'Saisis le code de Home Assistant';
  @override
  String get haErrBadCode => 'Code invalide ou expiré';
  @override
  String get haErrNoIntegration => 'Intégration wa:sh introuvable dans HA';
  @override
  String get haErrTooMany => 'Trop de tentatives, patiente un instant';
  @override
  String haErrStatus(int s) => 'HA répond avec le statut $s';
  @override
  String get haErrUnexpected => 'Réponse inattendue de HA';
  @override
  String get haErrNotPaired => 'Pas encore associé';
  @override
  String get haErrRemoved => 'Association supprimée dans HA, associe à nouveau';
  @override
  String get haErrUnreachable => 'HA injoignable';
  @override
  String get haErrCert => 'Problème de certificat (https)';
  @override
  String get haErrBadAddress => 'Adresse invalide';
  @override
  String haErrOther(Object e) => 'Erreur : $e';

  // ── Notifications ──
  @override
  String get chRunning => 'En marche';
  @override
  String get chRunningDesc => 'Affichage permanent du temps restant et de la progression.';
  @override
  String get chSoon => 'Bientôt fini';
  @override
  String get chSoonDesc => '10 minutes avant la fin, le temps de se mettre en route.';
  @override
  String get chDone => 'Terminé';
  @override
  String get chDoneDesc => 'Quand la machine a terminé.';
  @override
  String get chNudge => 'Relances';
  @override
  String get chNudgeDesc => '« Rappelle-moi » et « Toujours pas récupéré ? ».';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Tout sur le lave-linge.'
      : 'Tout sur le sèche-linge.';
  @override
  String get soonTitle => 'Bientôt fini';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)} : encore $lead minutes, prépare-toi à descendre.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'Le linge est prêt'
      : 'Le sèche-linge a terminé';
  @override
  String get doneNotifBody => 'Va le chercher avant que le voisin n’emprunte tes chaussettes préférées.';
  @override
  String get nudgeTitle => 'Toujours pas récupéré ?';
  @override
  List<String> get nudges => const [
        'Tes chaussettes commencent à se sentir seules.',
        'La buanderie a appelé : ton linge t’attend.',
        'Les voisins lorgnent déjà la machine.',
        'Le linge propre ne reste frais que si on le sort.',
        'Un petit tour à la buanderie ? Ton linge sera ravi.',
      ];
  @override
  String get snoozeTitle => 'Toujours là-bas ?';
  @override
  String snoozeBody(Machine m) => '${machine(m)} : ton linge t’attend encore.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? 'Laver : $program'
      : 'Sécher : $program';
  @override
  String startedSnack(String program, String clock) => '$program en marche, fini à $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Couleurs 40°', 105), Program('Serviettes 60°', 130)],
        Machine.dry => const [Program('Coton', 100), Program('Synthétiques', 60)],
      };
}
