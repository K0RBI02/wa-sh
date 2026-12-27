import '../l10n.dart';
import '../models.dart';

/// Español.
class Es extends S {
  const Es();

  @override
  String get code => 'es';

  // ── Machines ──
  @override
  String machine(Machine m) => m == Machine.wash
      ? 'Lavadora'
      : 'Secadora';
  @override
  String verb(Machine m) => m == Machine.wash
      ? 'Lavar'
      : 'Secar';
  @override
  String machineRunningTitle(Machine m) => m == Machine.wash
      ? 'Lavadora en marcha'
      : 'Secadora en marcha';

  // ── Time ──
  @override
  String get hoursUnit => 'h';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'termina a las $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => '¡Lista!\nA recoger.';
  @override
  String get homeDoneBody => 'Al menos una máquina ha terminado: ve a por la ropa.';
  @override
  String get homeBothTitle => 'Todo\nen marcha.';
  @override
  String get homeBothBody => 'La lavadora y la secadora giran a la vez; nosotros vigilamos las dos.';
  @override
  String get homeOneTitle => 'Una\nen marcha.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'La secadora sigue libre. ¿La pones también?'
      : 'La lavadora sigue libre.';
  @override
  String get homeIdleTitle => '¿Hoy toca\nlavar?';
  @override
  String get homeIdleBody => 'Ahora no hay nada en marcha. Pon una carga y te avisamos antes de que termine.';
  @override
  String get tagSocks => 'Ningún calcetín se queda atrás.';
  @override
  String get tagTwo => 'Dos máquinas, cero estrés.';
  @override
  String get myPrograms => 'Mis programas';
  @override
  String startMachine(Machine m) => 'Iniciar ${machine(m).toLowerCase()}';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} terminada: a recoger';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} en marcha, quedan $minutes minutos';
  @override
  String get idle => 'libre';
  @override
  String get start => 'Iniciar';
  @override
  String get done => 'Lista';
  @override
  String get collectExcl => '¡a recoger!';
  @override
  String runningChip(Machine m) => 'En marcha';
  @override
  String get since => 'desde ';
  @override
  String get doneAtLabel => 'fin ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} ya en marcha';
  @override
  String get replaceTimer => 'Se sustituirá el temporizador actual.';
  @override
  String get keep => 'Mantener';
  @override
  String get restart => 'Reiniciar';
  @override
  String get customTime => 'Otro tiempo';
  @override
  String get startTitle => 'Poner\nla ropa';
  @override
  String get startBody => 'Elige **tu programa** o fija otro tiempo; nosotros lo vigilamos por ti.';
  @override
  String get startTimer => 'Iniciar';
  @override
  String get changedMind => '¿Mejor no?';
  @override
  String get back => 'Volver';
  @override
  String get custom => 'Otro';
  @override
  String get pickTime => 'Elegir';
  @override
  String get minus15 => '15 minutos menos';
  @override
  String get plus15 => '15 minutos más';
  @override
  String get applyTime => 'Usar este tiempo';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Con\ncalma';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Tu ropa está dando vueltas. Te **avisamos $lead minutos antes**: no hace falta que bajes a mirar.'
      : 'La secadora sopla a tope. Te **avisamos $lead minutos antes**: no hace falta que bajes a mirar.';
  @override
  String get toOverview => 'Resumen';
  @override
  String get alreadyDone => 'Ya terminó';

  // ── Step 3 ──
  @override
  String get basementTitle => 'A por\nla ropa';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Tu ropa está **lista**. Sácala antes de que el vecino tome prestados tus calcetines favoritos.'
      : 'La secadora ha **terminado**. Vacíala antes de que el vecino tome prestados tus calcetines favoritos.';
  @override
  String get doneSpace => 'Terminó ';
  @override
  String get justNow => 'ahora mismo';
  @override
  String sinceMinutes(int m) => 'hace $m min';
  @override
  String sinceHours(int h, int m) => 'hace $h h $m min';
  @override
  String get onToDryer => 'Y ahora, a la secadora';
  @override
  String get onToDryerSub => 'Iniciar ya el temporizador de la secadora';
  @override
  String get collected => 'Recogida';
  @override
  String get noTime => '¿Ahora no puedes?';
  @override
  String get remind5 => 'Avísame en 5 min';
  @override
  String get willRemind5 => 'Te aviso en 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Paso $n de 3';
  @override
  String stepProgress(int n, int pct) => 'Paso $n de 3, $pct por ciento completado';

  // ── My programs ──
  @override
  String get twoFavourites => 'Dos favoritos por máquina';
  @override
  String get close => 'Cerrar';
  @override
  String get programsHint => 'Tus programas aparecen directamente al iniciar. Para todo lo demás está «Otro tiempo».';
  @override
  String get save => 'Guardar';
  @override
  String program(int n) => 'Programa $n';
  @override
  String programMinus(int n) => 'Programa $n: 5 minutos menos';
  @override
  String programPlus(int n) => 'Programa $n: 5 minutos más';
  @override
  String get notifications => 'Notificaciones';
  @override
  String get notificationsSub => 'Ajustables por máquina';
  @override
  String get notificationsOpen => 'Abrir las notificaciones en los ajustes del sistema';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Vinculado';
  @override
  String get haReachable => 'Accesible';
  @override
  String get haAddress => 'Dirección';
  @override
  String get haCode => 'Código de vinculación';
  @override
  String get haCodeHint => 'p. ej. K7Q-2M9';
  @override
  String get haPair => 'Vincular';
  @override
  String get haTest => 'Probar conexión';
  @override
  String get haUnpair => 'Desvincular';
  @override
  String haPairedWith(String name) => 'Vinculado con «$name»';
  @override
  String get haIntro => 'Opcional: en Home Assistant elige «Añadir integración → wa:sh» e introduce aquí el código.';
  @override
  String get haErrNoAddress => 'Introduce la dirección';
  @override
  String get haErrNoCode => 'Introduce el código de Home Assistant';
  @override
  String get haErrBadCode => 'Código no válido o caducado';
  @override
  String get haErrNoIntegration => 'Integración wa:sh no encontrada en HA';
  @override
  String get haErrTooMany => 'Demasiados intentos: espera un momento';
  @override
  String haErrStatus(int s) => 'HA responde con el estado $s';
  @override
  String get haErrUnexpected => 'Respuesta inesperada de HA';
  @override
  String get haErrNotPaired => 'Aún no vinculado';
  @override
  String get haErrRemoved => 'Vinculación eliminada en HA: vuelve a vincular';
  @override
  String get haErrUnreachable => 'HA no accesible';
  @override
  String get haErrCert => 'Problema de certificado (https)';
  @override
  String get haErrBadAddress => 'Dirección no válida';
  @override
  String haErrOther(Object e) => 'Error: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'En marcha';
  @override
  String get chRunningDesc => 'Aviso permanente con tiempo restante y progreso.';
  @override
  String get chSoon => 'Casi lista';
  @override
  String get chSoonDesc => '10 minutos antes del final: hora de ir bajando.';
  @override
  String get chDone => 'Terminada';
  @override
  String get chDoneDesc => 'Cuando la máquina ha terminado.';
  @override
  String get chNudge => 'Insistencia';
  @override
  String get chNudgeDesc => '«Avísame otra vez» y «¿Aún sin recoger?».';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Todo sobre la lavadora.'
      : 'Todo sobre la secadora.';
  @override
  String get soonTitle => 'Casi lista';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: quedan $lead minutos, ve preparándote.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'La ropa está lista'
      : 'La secadora ha terminado';
  @override
  String get doneNotifBody => 'Ve a por ella antes de que el vecino tome prestados tus calcetines favoritos.';
  @override
  String get nudgeTitle => '¿Aún sin recoger?';
  @override
  List<String> get nudges => const [
        'Tus calcetines empiezan a sentirse solos.',
        'Ha llamado la lavandería: tu ropa te espera.',
        'Los vecinos ya miran la máquina de reojo.',
        'La ropa limpia solo sigue fresca si la sacas.',
        '¿Un paseíto a por la ropa? Se alegrará de verte.',
      ];
  @override
  String get snoozeTitle => '¿Sigue ahí?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: tu ropa todavía te espera.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? 'Lavar: $program'
      : 'Secar: $program';
  @override
  String startedSnack(String program, String clock) => '$program en marcha: termina a las $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Color 40°', 105), Program('Toallas 60°', 130)],
        Machine.dry => const [Program('Algodón', 100), Program('Sintéticos', 60)],
      };
}
