import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wash/ha.dart';
import 'package:wash/l10n.dart';
import 'package:wash/models.dart';

/// Replaces HTTP: remembers requests and answers as told.
class FakeHa {
  final calls = <(String, Object)>[];
  HaResponse Function(String url, Object body) answer = (_, _) => const HaResponse(200, {'ok': true});

  Future<HaResponse> call(String url, Object body) async {
    calls.add((url, body));
    return answer(url, body);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HomeAssistant ha;
  late FakeHa fake;
  final start = DateTime(2026, 11, 15, 12, 0);
  final run = Run(
    machine: Machine.wash,
    programName: 'Bunt 40°',
    start: start,
    end: start.add(const Duration(minutes: 100)),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    fake = FakeHa();
    ha = await HomeAssistant.load(send: fake.call);
  });

  tearDown(() => ha.dispose());

  test('cleans up the address', () {
    expect(HomeAssistant.normalizeUrl(' homeassistant.local:8123/ '), 'http://homeassistant.local:8123');
    expect(HomeAssistant.normalizeUrl('https://ha.example.org//'), 'https://ha.example.org');
  });

  test('reports: idle, running, finished', () {
    expect(ha.payloadFor(Machine.dry, null, now: start), {'type': 'update', 'machine': 'dry', 'state': 'idle'});
    final p = ha.payloadFor(Machine.wash, run, now: start.add(const Duration(minutes: 25)));
    expect(p['machine'], 'wash');
    expect(p['state'], 'running');
    expect(p['program'], 'Bunt 40°');
    expect(p['end'], run.end.toUtc().toIso8601String());
    expect(ha.payloadFor(Machine.wash, run, now: start.add(const Duration(hours: 2)))['state'], 'finished');
  });

  test('pairs with a code', () async {
    fake.answer = (url, _) => url.endsWith('/api/wash/pair')
        ? const HaResponse(200, {'name': 'Laundry room', 'webhook_id': 'abc123', 'cloudhook_url': null})
        : const HaResponse(200, {'ok': true});

    expect(ha.paired, isFalse);
    expect(await ha.pair(url: 'ha.local:8123', code: 'k7q-2m9'), isNull);
    expect(ha.paired, isTrue);
    expect(ha.name, 'Laundry room');
    expect(fake.calls.first.$1, 'http://ha.local:8123/api/wash/pair');
    expect(fake.calls.first.$2, {'code': 'k7q-2m9'});

    await ha.report(Machine.wash, run);
    expect(fake.calls.last.$1, 'http://ha.local:8123/api/webhook/abc123');
    expect((fake.calls.last.$2 as Map)['state'], isNotNull);

    // The pairing survives an app restart.
    final again = await HomeAssistant.load(send: fake.call);
    expect(again.paired, isTrue);
    expect(again.name, 'Laundry room');
    again.dispose();
  });

  test('wrong code and missing integration', () async {
    fake.answer = (_, _) => const HaResponse(404, {'message': 'Code invalid or expired.'});
    expect(await ha.pair(url: 'ha.local', code: 'XXX'), t.haErrBadCode);
    fake.answer = (_, _) => const HaResponse(404, '404: Not Found');
    expect(await ha.pair(url: 'ha.local', code: 'XXX'), t.haErrNoIntegration);
    expect(await ha.pair(url: '', code: 'XXX'), t.haErrNoAddress);
    expect(ha.paired, isFalse);
  });

  test('not reachable locally → cloud address', () async {
    fake.answer = (url, _) => url.endsWith('/api/wash/pair')
        ? const HaResponse(200, {'name': 'W', 'webhook_id': 'id', 'cloudhook_url': 'https://hooks.nabu.casa/x'})
        : url.startsWith('https://hooks')
            ? const HaResponse(200, {'ok': true})
            : const HaResponse(502, null);
    await ha.pair(url: 'ha.local', code: 'C');
    fake.calls.clear();
    expect(await ha.test(), isNull);
    expect(fake.calls.map((c) => c.$1), ['http://ha.local/api/webhook/id', 'https://hooks.nabu.casa/x']);
  });

  test('unpairs', () async {
    fake.answer = (url, _) => url.endsWith('/pair')
        ? const HaResponse(200, {'name': 'W', 'webhook_id': 'id'})
        : const HaResponse(200, {'ok': true});
    await ha.pair(url: 'ha.local', code: 'C');
    await ha.unpair();
    expect(ha.paired, isFalse);
    expect(await ha.test(), t.haErrNotPaired);
  });

  test('sync: the state from HA is passed on', () async {
    final now = DateTime.now().toUtc();
    fake.answer = (url, body) => url.endsWith('/pair')
        ? const HaResponse(200, {'name': 'W', 'webhook_id': 'id'})
        : HaResponse(200, {
            'ok': true,
            'machines': {
              'wash': {
                'state': 'running',
                'program': 'Handtücher 60°',
                'start': now.toIso8601String(),
                'end': now.add(const Duration(minutes: 130)).toIso8601String(),
                'changed': now.toIso8601String(),
              },
              'dry': {'state': 'idle', 'changed': null},
            },
          });
    final got = <RemoteState>[];
    ha.onRemote = got.addAll;
    ha.programsProvider = () => {'wash': [], 'dry': []};
    await ha.pair(url: 'ha.local', code: 'C');
    got.clear();
    await ha.sync();
    expect(fake.calls.last.$2, containsPair('type', 'sync'));
    expect((fake.calls.last.$2 as Map)['programs'], isNotNull);
    expect(got, hasLength(1), reason: 'a dryer without a timestamp is ignored');
    expect(got.single.machine, Machine.wash);
    expect(got.single.state, 'running');
    expect(got.single.end!.difference(got.single.start!).inMinutes, 130);
  });

  test('a report carries the time of the change', () {
    final changed = DateTime.utc(2026, 11, 15, 20);
    final p = ha.payloadFor(Machine.wash, null, changed: changed);
    expect(p['changed'], '2026-11-15T20:00:00.000Z');
  });
}
