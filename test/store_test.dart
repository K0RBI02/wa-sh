import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wash/ha.dart';
import 'package:wash/models.dart';
import 'package:wash/store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late WashStore store;

  Future<void> boot([Map<String, Object> prefs = const {}]) async {
    SharedPreferences.setMockInitialValues(prefs);
    await HomeAssistant.load();
    store = await WashStore.load();
  }

  tearDown(() {
    store.dispose();
    HomeAssistant.instance.dispose();
  });

  test('washer and dryer run independently', () async {
    await boot();
    await store.start(Machine.wash, 'Bunt 40°', 105);
    await store.start(Machine.dry, 'Baumwolle', 100);

    expect(store.run(Machine.wash)!.programName, 'Bunt 40°');
    expect(store.run(Machine.dry)!.total, const Duration(minutes: 100));

    await store.collect(Machine.wash);
    expect(store.run(Machine.wash), isNull);
    expect(store.run(Machine.dry), isNotNull, reason: 'the dryer keeps running');
  });

  test('“already done” ends right away, the laundry stays until collected', () async {
    await boot();
    await store.start(Machine.wash, 'Kurz', 30);
    await store.finishNow(Machine.wash);

    final run = store.run(Machine.wash);
    expect(run, isNotNull);
    expect(run!.isDone(DateTime.now()), isTrue);
  });

  test('stopping the timer frees the machine', () async {
    await boot();
    await store.start(Machine.dry, 'Extra', 120);
    await store.stop(Machine.dry);
    expect(store.run(Machine.dry), isNull);
  });

  test('a new start replaces the old timer of the same machine', () async {
    await boot();
    await store.start(Machine.wash, 'Bunt 40°', 105);
    await store.start(Machine.wash, 'Eigene Zeit', 45);
    expect(store.run(Machine.wash)!.programName, 'Eigene Zeit');
    expect(store.run(Machine.wash)!.total, const Duration(minutes: 45));
  });

  test('running timers survive an app restart', () async {
    await boot();
    final run = await store.start(Machine.wash, 'Bunt 40°', 105);
    store.dispose();
    HomeAssistant.instance.dispose();

    // Same storage, new instance – as after an app restart.
    await HomeAssistant.load();
    store = await WashStore.load();
    final back = store.run(Machine.wash);
    expect(back, isNotNull);
    expect(back!.end, run.end);
    expect(back.programName, 'Bunt 40°');
  });

  test('changed programs are saved', () async {
    await boot();
    store.updateProgram(Machine.dry, 1, const Program('Wolle', 45));
    await Future<void>.delayed(Duration.zero);
    store.dispose();
    HomeAssistant.instance.dispose();

    await HomeAssistant.load();
    store = await WashStore.load();
    expect(store.programs(Machine.dry)[1].name, 'Wolle');
    expect(store.programs(Machine.dry)[1].minutes, 45);
    expect(store.programs(Machine.wash)[0].name, defaultPrograms[Machine.wash]![0].name);
  });

  test('broken stored data falls back to defaults instead of crashing', () async {
    await boot({'programs.v1': 'kaputt', 'runs.v1': '[{'});
    expect(store.programs(Machine.wash)[0].name, defaultPrograms[Machine.wash]![0].name);
    expect(store.run(Machine.wash), isNull);
    expect(store.run(Machine.dry), isNull);
  });

  group('Sync with Home Assistant', () {
    setUp(boot);

    RemoteState remote(String state, DateTime changed, {int minutes = 60}) => RemoteState(
          machine: Machine.wash,
          state: state,
          changed: changed,
          program: 'Handtücher 60°',
          start: state == 'idle' ? null : changed,
          end: state == 'idle' ? null : changed.add(Duration(minutes: minutes)),
        );

    test('started in HA → the app takes over the run', () async {
      final now = DateTime.now();
      await store.applyRemote([remote('running', now.add(const Duration(seconds: 5)))]);
      expect(store.run(Machine.wash)?.programName, 'Handtücher 60°');
      expect(store.run(Machine.dry), isNull);
    });

    test('collected in HA → the app frees the machine', () async {
      await store.start(Machine.wash, 'Bunt 40°', 105);
      await store.applyRemote([remote('idle', DateTime.now().add(const Duration(seconds: 5)))]);
      expect(store.run(Machine.wash), isNull);
    });

    test('an older state from HA changes nothing', () async {
      await store.start(Machine.wash, 'Bunt 40°', 105);
      await store.applyRemote([remote('idle', DateTime.now().subtract(const Duration(minutes: 5)))]);
      expect(store.run(Machine.wash)?.programName, 'Bunt 40°');
    });
  });
}
