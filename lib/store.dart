import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wash_live/wash_live.dart';

import 'ha.dart';
import 'models.dart';
import 'notifications.dart';
import 'l10n.dart';

/// Holds programs and running loads. Washer and dryer each have their own
/// slot and run completely independently of each other.
class WashStore extends ChangeNotifier {
  WashStore._(this._prefs);

  static const _kPrograms = 'programs.v1';
  static const _kRuns = 'runs.v1';
  static const _kChanged = 'changed.v1';

  final SharedPreferences _prefs;
  final Map<Machine, List<Program>> _programs = {
    for (final m in Machine.values) m: List.of(defaultPrograms[m]!),
  };
  final Map<Machine, Run> _runs = {};

  /// When each machine's state last changed – for syncing with
  /// Home Assistant (the more recent change wins).
  final Map<Machine, DateTime> _changed = {};
  Timer? _ticker;
  final Set<Machine> _doneReported = {};

  static Future<WashStore> load() async {
    final prefs = await SharedPreferences.getInstance();
    final s = WashStore._(prefs);
    s._read();
    s._ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (s._runs.isEmpty) return;
      s._reportFinished();
      s.notifyListeners();
    });
    // Home Assistant: report our own state, apply the state from HA.
    final ha = HomeAssistant.instance
      ..onRemote = s.applyRemote
      ..programsProvider = s._programsJson;
    for (final m in Machine.values) {
      final r = s._runs[m];
      if (r != null && r.isDone(DateTime.now())) s._doneReported.add(m);
      ha.report(m, r, changed: s._changedAt(m));
    }
    ha.sync();
    for (final m in Machine.values) {
      s._widget(m);
    }
    // Restore the native “running” display after a restart.
    for (final r in s._runs.values) {
      if (!r.isDone(DateTime.now())) _showLive(r);
    }
    return s;
  }

  void _read() {
    try {
      final p = _prefs.getString(_kPrograms);
      if (p != null) {
        final j = jsonDecode(p) as Map<String, dynamic>;
        for (final m in Machine.values) {
          final list = (j[m.name] as List?)?.cast<Map<String, dynamic>>();
          if (list != null && list.length == 2) {
            _programs[m] = list.map(Program.fromJson).toList();
          }
        }
      }
      final c = _prefs.getString(_kChanged);
      if (c != null) {
        (jsonDecode(c) as Map<String, dynamic>).forEach((k, v) {
          final m = Machine.values.where((x) => x.name == k).firstOrNull;
          final d = DateTime.tryParse('$v');
          if (m != null && d != null) _changed[m] = d;
        });
      }
      final r = _prefs.getString(_kRuns);
      if (r != null) {
        for (final e in (jsonDecode(r) as List).cast<Map<String, dynamic>>()) {
          final run = Run.fromJson(e);
          _runs[run.machine] = run;
        }
      }
    } catch (e) {
      debugPrint('Stored data unreadable, starting fresh: $e');
    }
  }

  Future<void> _save() async {
    await _prefs.setString(
      _kPrograms,
      jsonEncode({for (final m in Machine.values) m.name: _programs[m]!.map((p) => p.toJson()).toList()}),
    );
    await _prefs.setString(_kRuns, jsonEncode(_runs.values.map((r) => r.toJson()).toList()));
    await _prefs.setString(_kChanged, jsonEncode({for (final e in _changed.entries) e.key.name: e.value.toIso8601String()}));
  }

  // ── Programs ─────────────────────────────────────────────

  List<Program> programs(Machine m) => List.unmodifiable(_programs[m]!);

  void updateProgram(Machine m, int index, Program p) {
    _programs[m]![index] = p;
    notifyListeners();
    _save();
    _syncSoon();
  }

  Timer? _syncTimer;

  /// Report programs to HA only once typing has stopped.
  void _syncSoon() {
    _syncTimer?.cancel();
    _syncTimer = Timer(const Duration(seconds: 2), HomeAssistant.instance.sync);
  }

  Map<String, Object?> _programsJson() => {
        for (final m in Machine.values) m.name: _programs[m]!.map((p) => p.toJson()).toList(),
      };

  /// Without a stored timestamp (older version): start of the run or “long ago”.
  DateTime _changedAt(Machine m) => _changed[m] ?? _runs[m]?.start ?? DateTime(2000);

  // ── Runs ─────────────────────────────────────────────────

  Run? run(Machine m) => _runs[m];
  bool get anyRunning => _runs.isNotEmpty;

  Future<Run> start(Machine m, String programName, int minutes) async {
    final now = DateTime.now();
    final run = Run(machine: m, programName: programName, start: now, end: now.add(Duration(minutes: minutes)));
    _runs[m] = run;
    _changed[m] = now;
    _widget(m);
    notifyListeners();
    await _save();
    await Notifier.instance.requestPermissions();
    _doneReported.remove(m);
    HomeAssistant.instance.report(m, run, changed: now);
    await Notifier.instance.scheduleRun(run);
    await _showLive(run);
    return run;
  }

  /// Done earlier than planned (e.g. the machine was faster).
  Future<void> finishNow(Machine m) async {
    final r = _runs[m];
    if (r == null) return;
    final now = DateTime.now();
    _runs[m] = Run(
      machine: m,
      programName: r.programName,
      start: r.start.isAfter(now) ? now : r.start,
      end: now,
    );
    _changed[m] = now;
    _widget(m);
    notifyListeners();
    await _save();
    _doneReported.add(m);
    HomeAssistant.instance.report(m, _runs[m], changed: now);
    // Now only schedules “not collected yet?” in 15 minutes.
    await Notifier.instance.scheduleRun(_runs[m]!);
    await WashLive.stop(m.name);
  }

  /// Cancel the timer (started by mistake).
  Future<void> stop(Machine m) => _clear(m);

  /// Laundry collected – the slot is free again.
  Future<void> collect(Machine m) => _clear(m);

  Future<void> snooze(Machine m) => Notifier.instance.snooze(m, const Duration(minutes: 5));

  Future<void> _clear(Machine m, {bool report = true}) async {
    _runs.remove(m);
    _doneReported.remove(m);
    if (report) _changed[m] = DateTime.now();
    _widget(m);
    notifyListeners();
    if (report) HomeAssistant.instance.report(m, null, changed: _changed[m]);
    await _save();
    await Notifier.instance.cancel(m);
    await WashLive.stop(m.name);
  }

  /// Time ran out while the app is open → report “finished” to HA.
  void _reportFinished() {
    final now = DateTime.now();
    for (final r in _runs.values) {
      if (r.isDone(now) && _doneReported.add(r.machine)) {
        HomeAssistant.instance.report(r.machine, r, changed: _changedAt(r.machine));
      }
    }
  }

  /// Apply the state from Home Assistant – only if it is newer than ours
  /// (started, collected or “already done” there). Not reported back.
  Future<void> applyRemote(List<RemoteState> states) async {
    for (final r in states) {
      final m = r.machine;
      final local = _changed[m];
      // 1 s of leeway for clocks that aren't perfectly in sync.
      if (local != null && !r.changed.isAfter(local.add(const Duration(seconds: 1)))) continue;
      final current = _runs[m];
      if (r.state == 'idle') {
        _changed[m] = r.changed;
        if (current != null) {
          await _clear(m, report: false);
        } else {
          await _save();
        }
        continue;
      }
      if (r.start == null || r.end == null) continue;
      _changed[m] = r.changed;
      if (current != null && current.start == r.start && current.end == r.end) {
        await _save();
        continue;
      }
      final run = Run(machine: m, programName: r.program ?? t.customTime, start: r.start!, end: r.end!);
      _runs[m] = run;
      _widget(m);
      final done = run.isDone(DateTime.now());
      if (done) {
        _doneReported.add(m);
      } else {
        _doneReported.remove(m);
      }
      notifyListeners();
      await _save();
      await Notifier.instance.scheduleRun(run);
      if (done) {
        await WashLive.stop(m.name);
      } else {
        await _showLive(run);
      }
    }
  }

  /// Bring the home screen widget (Android) up to date.
  void _widget(Machine m) {
    final r = _runs[m];
    WashLive.updateWidget(
      machine: m.name,
      state: r == null ? 'idle' : (r.isDone(DateTime.now()) ? 'finished' : 'running'),
      program: r?.programName,
      start: r?.start,
      end: r?.end,
    );
  }

  static Future<void> _showLive(Run r) => WashLive.start(
        machine: r.machine.name,
        title: t.machineRunningTitle(r.machine),
        program: r.programName,
        start: r.start,
        end: r.end,
      );

  @override
  void dispose() {
    _ticker?.cancel();
    _syncTimer?.cancel();
    super.dispose();
  }
}

/// Makes the store available in the widget tree and rebuilds on changes.
class StoreScope extends InheritedNotifier<WashStore> {
  const StoreScope({super.key, required WashStore store, required super.child}) : super(notifier: store);

  static WashStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<StoreScope>()!.notifier!;

  static WashStore read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<StoreScope>()!.notifier!;
}
