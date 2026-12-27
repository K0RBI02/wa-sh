import '../l10n.dart';
import '../models.dart';

/// Polski.
class Pl extends S {
  const Pl();

  @override
  String get code => 'pl';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Pralka'
      : 'Suszarka';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Pranie'
      : 'Suszenie';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Pralka pracuje'
      : 'Suszarka pracuje';

  // ── Time ──
  @override
  String get hoursUnit => 'h';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'koniec o $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'Gotowe!\nDo odbioru.';
  @override
  String get homeDoneBody => 'Co najmniej jedno urządzenie skończyło – czas iść po pranie.';
  @override
  String get homeBothTitle => 'Obie\npracują.';
  @override
  String get homeBothBody => 'Pralka i suszarka kręcą się jednocześnie – pilnujemy obu.';
  @override
  String get homeOneTitle => 'Jedna\npracuje.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'Suszarka jest jeszcze wolna. Włączyć ją też?'
      : 'Pralka jest jeszcze wolna.';
  @override
  String get homeIdleTitle => 'Dziś\npranie?';
  @override
  String get homeIdleBody => 'Teraz nic nie pracuje. Włącz pranie – przypomnimy ci, zanim się skończy.';
  @override
  String get tagSocks => 'Żadna skarpetka nie zostaje.';
  @override
  String get tagTwo => 'Dwa urządzenia, zero stresu.';
  @override
  String get myPrograms => 'Moje programy';
  @override
  String startMachine(Machine m) => m == Machine.wash
      ? 'Uruchom pralkę'
      : 'Uruchom suszarkę';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)}: gotowe do odbioru';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} pracuje, zostało minut: $minutes';
  @override
  String get idle => 'wolna';
  @override
  String get start => 'Włącz';
  @override
  String get done => 'Gotowe';
  @override
  String get collectExcl => 'do odbioru!';
  @override
  String runningChip(Machine m) => 'Pracuje';
  @override
  String get since => 'od ';
  @override
  String get doneAtLabel => 'koniec ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} już pracuje';
  @override
  String get replaceTimer => 'Bieżący minutnik zostanie zastąpiony.';
  @override
  String get keep => 'Zostaw';
  @override
  String get restart => 'Od nowa';
  @override
  String get customTime => 'Własny czas';
  @override
  String get startTitle => 'Włącz\npranie';
  @override
  String get startBody => 'Wybierz **swój program** albo ustaw własny czas – my go przypilnujemy.';
  @override
  String get startTimer => 'Włącz minutnik';
  @override
  String get changedMind => 'Jednak nie?';
  @override
  String get back => 'Wróć';
  @override
  String get custom => 'Własny';
  @override
  String get pickTime => 'Ustaw';
  @override
  String get minus15 => '15 minut mniej';
  @override
  String get plus15 => '15 minut więcej';
  @override
  String get applyTime => 'Użyj tego czasu';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Tylko\nspokojnie';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Twoje pranie robi swoje okrążenia. **Przypomnimy ci $lead minut przed końcem** – nie musisz schodzić i sprawdzać.'
      : 'Suszarka dmucha na całego. **Przypomnimy ci $lead minut przed końcem** – nie musisz schodzić i sprawdzać.';
  @override
  String get toOverview => 'Przegląd';
  @override
  String get alreadyDone => 'Już gotowe';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Idź po\npranie';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Twoje pranie jest **gotowe**. Wyjmij je, zanim sąsiad pożyczy twoje ulubione skarpetki.'
      : 'Suszarka **skończyła**. Opróżnij ją, zanim sąsiad pożyczy twoje ulubione skarpetki.';
  @override
  String get doneSpace => 'Gotowe ';
  @override
  String get justNow => 'przed chwilą';
  @override
  String sinceMinutes(int m) => 'od $m min';
  @override
  String sinceHours(int h, int m) => 'od $h h $m min';
  @override
  String get onToDryer => 'Teraz do suszarki';
  @override
  String get onToDryerSub => 'Od razu włącz minutnik suszarki';
  @override
  String get collected => 'Odebrane';
  @override
  String get noTime => 'Nie masz czasu?';
  @override
  String get remind5 => 'Przypomnij za 5 min';
  @override
  String get willRemind5 => 'Przypomnę za 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Krok $n z 3';
  @override
  String stepProgress(int n, int pct) => 'Krok $n z 3, ukończono $pct procent';

  // ── My programs ──
  @override
  String get twoFavourites => 'Dwa ulubione na urządzenie';
  @override
  String get close => 'Zamknij';
  @override
  String get programsHint => 'Twoje programy pojawiają się od razu przy włączaniu. Do wszystkiego innego jest „Własny czas”.';
  @override
  String get save => 'Zapisz';
  @override
  String program(int n) => 'Program $n';
  @override
  String programMinus(int n) => 'Program $n: 5 minut mniej';
  @override
  String programPlus(int n) => 'Program $n: 5 minut więcej';
  @override
  String get notifications => 'Powiadomienia';
  @override
  String get notificationsSub => 'Osobno dla każdego urządzenia';
  @override
  String get notificationsOpen => 'Otwórz powiadomienia w ustawieniach systemu';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Sparowano';
  @override
  String get haReachable => 'Dostępny';
  @override
  String get haAddress => 'Adres';
  @override
  String get haCode => 'Kod parowania';
  @override
  String get haCodeHint => 'np. K7Q-2M9';
  @override
  String get haPair => 'Sparuj';
  @override
  String get haTest => 'Sprawdź połączenie';
  @override
  String get haUnpair => 'Rozłącz';
  @override
  String haPairedWith(String name) => 'Sparowano z „$name”';
  @override
  String get haIntro => 'Opcjonalnie: w Home Assistant wybierz „Dodaj integrację → wa:sh”, a potem wpisz tu kod.';
  @override
  String get haErrNoAddress => 'Wpisz adres';
  @override
  String get haErrNoCode => 'Wpisz kod z Home Assistant';
  @override
  String get haErrBadCode => 'Kod nieprawidłowy lub wygasł';
  @override
  String get haErrNoIntegration => 'Nie znaleziono integracji wa:sh w HA';
  @override
  String get haErrTooMany => 'Za dużo prób – poczekaj chwilę';
  @override
  String haErrStatus(int s) => 'HA odpowiada statusem $s';
  @override
  String get haErrUnexpected => 'Nieoczekiwana odpowiedź HA';
  @override
  String get haErrNotPaired => 'Jeszcze nie sparowano';
  @override
  String get haErrRemoved => 'Parowanie usunięto w HA – sparuj ponownie';
  @override
  String get haErrUnreachable => 'HA niedostępny';
  @override
  String get haErrCert => 'Problem z certyfikatem (https)';
  @override
  String get haErrBadAddress => 'Nieprawidłowy adres';
  @override
  String haErrOther(Object e) => 'Błąd: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'Pracuje';
  @override
  String get chRunningDesc => 'Stałe powiadomienie z pozostałym czasem i postępem.';
  @override
  String get chSoon => 'Zaraz koniec';
  @override
  String get chSoonDesc => '10 minut przed końcem – pora się zbierać.';
  @override
  String get chDone => 'Gotowe';
  @override
  String get chDoneDesc => 'Gdy urządzenie skończy.';
  @override
  String get chNudge => 'Ponaglenia';
  @override
  String get chNudgeDesc => '„Przypomnij ponownie” i „Jeszcze nie odebrane?”.';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Wszystko o pralce.'
      : 'Wszystko o suszarce.';
  @override
  String get soonTitle => 'Zaraz koniec';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: jeszcze $lead minut – powoli się zbieraj.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'Pranie gotowe'
      : 'Suszarka skończyła';
  @override
  String get doneNotifBody => 'Idź po nie, zanim sąsiad pożyczy twoje ulubione skarpetki.';
  @override
  String get nudgeTitle => 'Jeszcze nie odebrane?';
  @override
  List<String> get nudges => const [
        'Twoje skarpetki zaczynają czuć się samotne.',
        'Dzwoniła pralnia: twoje pranie czeka.',
        'Sąsiedzi już zerkają na pralkę.',
        'Pranie zostaje świeże tylko wtedy, gdy je wyjmiesz.',
        'Mały spacer do pralni? Pranie się ucieszy.',
      ];
  @override
  String get snoozeTitle => 'Nadal tam leży?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: twoje pranie wciąż na ciebie czeka.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? 'Pranie: $program'
      : 'Suszenie: $program';
  @override
  String startedSnack(String program, String clock) => '$program – start, koniec o $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Kolory 40°', 105), Program('Ręczniki 60°', 130)],
        Machine.dry => const [Program('Bawełna', 100), Program('Syntetyki', 60)],
      };
}
