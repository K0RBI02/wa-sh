import '../l10n.dart';
import '../models.dart';

/// Português (Brasil).
class Pt extends S {
  const Pt();

  @override
  String get code => 'pt';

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
      ? 'Lavadora funcionando'
      : 'Secadora funcionando';

  // ── Time ──
  @override
  String get hoursUnit => 'h';
  @override
  String get minutesUnit => 'min';
  @override
  String finishesAt(String clock) => 'termina às $clock';

  // ── Home screen ──
  @override
  String get homeDoneTitle => 'Pronto!\nVá buscar.';
  @override
  String get homeDoneBody => 'Pelo menos uma máquina terminou: hora de buscar a roupa.';
  @override
  String get homeBothTitle => 'Tudo\nrodando.';
  @override
  String get homeBothBody => 'Lavadora e secadora estão girando ao mesmo tempo, e a gente fica de olho nas duas.';
  @override
  String get homeOneTitle => 'Uma\nrodando.';
  @override
  String homeOneBody(bool washRunning) => washRunning
      ? 'A secadora ainda está livre. Vamos ligar também?'
      : 'A lavadora ainda está livre.';
  @override
  String get homeIdleTitle => 'Dia de\nlavar?';
  @override
  String get homeIdleBody => 'Nada rodando agora. Comece uma carga e a gente avisa antes de terminar.';
  @override
  String get tagSocks => 'Nenhuma meia fica para trás.';
  @override
  String get tagTwo => 'Duas máquinas, zero estresse.';
  @override
  String get myPrograms => 'Meus programas';
  @override
  String startMachine(Machine m) => 'Iniciar ${machine(m).toLowerCase()}';
  @override
  String machineDoneCollect(Machine m) => '${machine(m)} terminou: vá buscar';
  @override
  String machineRunningFor(Machine m, int minutes) => '${machine(m)} funcionando, faltam $minutes minutos';
  @override
  String get idle => 'livre';
  @override
  String get start => 'Iniciar';
  @override
  String get done => 'Pronto';
  @override
  String get collectExcl => 'vá buscar!';
  @override
  String runningChip(Machine m) => 'Rodando';
  @override
  String get since => 'desde ';
  @override
  String get doneAtLabel => 'fim ';

  // ── Step 1 ──
  @override
  String alreadyRunning(Machine m) => '${machine(m)} já está funcionando';
  @override
  String get replaceTimer => 'O timer atual será substituído.';
  @override
  String get keep => 'Manter';
  @override
  String get restart => 'Reiniciar';
  @override
  String get customTime => 'Outro tempo';
  @override
  String get startTitle => 'Pôr para\nlavar';
  @override
  String get startBody => 'Escolha **seu programa** ou defina outro tempo, e a gente fica de olho para você.';
  @override
  String get startTimer => 'Iniciar timer';
  @override
  String get changedMind => 'Mudou de ideia?';
  @override
  String get back => 'Voltar';
  @override
  String get custom => 'Outro';
  @override
  String get pickTime => 'Escolher';
  @override
  String get minus15 => '15 minutos a menos';
  @override
  String get plus15 => '15 minutos a mais';
  @override
  String get applyTime => 'Usar este tempo';

  // ── Step 2 ──
  @override
  String get relaxTitle => 'Fique\ntranquilo';
  @override
  String runningBody(Machine m, int lead) => m == Machine.wash
      ? 'Sua roupa está dando as voltas dela. A gente **avisa $lead minutos antes**, não precisa descer para olhar.'
      : 'A secadora está soprando com tudo. A gente **avisa $lead minutos antes**, não precisa descer para olhar.';
  @override
  String get toOverview => 'Visão geral';
  @override
  String get alreadyDone => 'Já terminou';

  // ── Step 3 ──
  @override
  String get basementTitle => 'Busque\na roupa';
  @override
  String doneBody(Machine m) => m == Machine.wash
      ? 'Sua roupa está **pronta**. Tire antes que o vizinho pegue emprestadas as suas meias favoritas.'
      : 'A secadora **terminou**. Esvazie antes que o vizinho pegue emprestadas as suas meias favoritas.';
  @override
  String get doneSpace => 'Terminou ';
  @override
  String get justNow => 'agora mesmo';
  @override
  String sinceMinutes(int m) => 'há $m min';
  @override
  String sinceHours(int h, int m) => 'há $h h $m min';
  @override
  String get onToDryer => 'Agora, para a secadora';
  @override
  String get onToDryerSub => 'Já iniciar o timer da secadora';
  @override
  String get collected => 'Já busquei';
  @override
  String get noTime => 'Sem tempo agora?';
  @override
  String get remind5 => 'Lembrar em 5 min';
  @override
  String get willRemind5 => 'Lembro você em 5 min';

  // ── Step indicator ──
  @override
  String step(int n) => 'Passo $n de 3';
  @override
  String stepProgress(int n, int pct) => 'Passo $n de 3, $pct por cento concluído';

  // ── My programs ──
  @override
  String get twoFavourites => 'Dois favoritos por máquina';
  @override
  String get close => 'Fechar';
  @override
  String get programsHint => 'Seus programas aparecem direto ao iniciar. Para todo o resto existe o “Outro tempo”.';
  @override
  String get save => 'Salvar';
  @override
  String program(int n) => 'Programa $n';
  @override
  String programMinus(int n) => 'Programa $n: 5 minutos a menos';
  @override
  String programPlus(int n) => 'Programa $n: 5 minutos a mais';
  @override
  String get notifications => 'Notificações';
  @override
  String get notificationsSub => 'Ajuste por máquina';
  @override
  String get notificationsOpen => 'Abrir as notificações nas configurações do sistema';

  // ── Home Assistant ──
  @override
  String get haPaired => 'Pareado';
  @override
  String get haReachable => 'Acessível';
  @override
  String get haAddress => 'Endereço';
  @override
  String get haCode => 'Código de pareamento';
  @override
  String get haCodeHint => 'ex.: K7Q-2M9';
  @override
  String get haPair => 'Parear';
  @override
  String get haTest => 'Testar conexão';
  @override
  String get haUnpair => 'Desparear';
  @override
  String haPairedWith(String name) => 'Pareado com “$name”';
  @override
  String get haIntro => 'Opcional: no Home Assistant, escolha “Adicionar integração → wa:sh” e digite o código aqui.';
  @override
  String get haErrNoAddress => 'Informe o endereço';
  @override
  String get haErrNoCode => 'Informe o código do Home Assistant';
  @override
  String get haErrBadCode => 'Código inválido ou expirado';
  @override
  String get haErrNoIntegration => 'Integração wa:sh não encontrada no HA';
  @override
  String get haErrTooMany => 'Tentativas demais: aguarde um momento';
  @override
  String haErrStatus(int s) => 'O HA respondeu com o status $s';
  @override
  String get haErrUnexpected => 'Resposta inesperada do HA';
  @override
  String get haErrNotPaired => 'Ainda não pareado';
  @override
  String get haErrRemoved => 'Pareamento removido no HA: pareie de novo';
  @override
  String get haErrUnreachable => 'HA inacessível';
  @override
  String get haErrCert => 'Problema de certificado (https)';
  @override
  String get haErrBadAddress => 'Endereço inválido';
  @override
  String haErrOther(Object e) => 'Erro: $e';

  // ── Notifications ──
  @override
  String get chRunning => 'Funcionando';
  @override
  String get chRunningDesc => 'Aviso fixo com tempo restante e progresso.';
  @override
  String get chSoon => 'Quase pronto';
  @override
  String get chSoonDesc => '10 minutos antes do fim: hora de ir andando.';
  @override
  String get chDone => 'Pronto';
  @override
  String get chDoneDesc => 'Quando a máquina termina.';
  @override
  String get chNudge => 'Insistência';
  @override
  String get chNudgeDesc => '“Lembrar de novo” e “Ainda não buscou?”.';
  @override
  String groupDesc(Machine m) => m == Machine.wash
      ? 'Tudo sobre a lavadora.'
      : 'Tudo sobre a secadora.';
  @override
  String get soonTitle => 'Quase pronto';
  @override
  String soonBody(Machine m, int lead) => '${machine(m)}: faltam $lead minutos, vá se preparando.';
  @override
  String doneTitle(Machine m) => m == Machine.wash
      ? 'A roupa está pronta'
      : 'A secadora terminou';
  @override
  String get doneNotifBody => 'Vá buscar antes que o vizinho pegue emprestadas as suas meias favoritas.';
  @override
  String get nudgeTitle => 'Ainda não buscou?';
  @override
  List<String> get nudges => const [
        'Suas meias estão começando a se sentir sozinhas.',
        'A lavanderia ligou: sua roupa está esperando.',
        'Os vizinhos já estão de olho na máquina.',
        'Roupa limpa só continua fresca se sair de lá.',
        'Um pulinho na lavanderia? Sua roupa vai adorar.',
      ];
  @override
  String get snoozeTitle => 'Ainda está lá?';
  @override
  String snoozeBody(Machine m) => '${machine(m)}: sua roupa ainda está esperando por você.';

  // ── Quick start ──
  @override
  String shortcut(Machine m, String program) => m == Machine.wash
      ? 'Lavar: $program'
      : 'Secar: $program';
  @override
  String startedSnack(String program, String clock) => '$program rodando: termina às $clock';

  // ── Starter programs (new installations only, max. 18 characters) ──
  @override
  List<Program> defaultPrograms(Machine m) => switch (m) {
        Machine.wash => const [Program('Coloridas 40°', 105), Program('Toalhas 60°', 130)],
        Machine.dry => const [Program('Algodão', 100), Program('Sintéticos', 60)],
      };
}
