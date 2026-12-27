import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wash/ha.dart';
import 'package:wash/l10n.dart';
import 'package:wash/main.dart';
import 'package:wash/models.dart';
import 'package:wash/screens/machine_flow.dart';
import 'package:wash/screens/programs_sheet.dart';
import 'package:wash/screens/start_screen.dart';
import 'package:wash/store.dart';
import 'package:wash/theme.dart';

/// The screens of the app in the order somebody sees them on laundry day.
enum Shot { idle, start, running, done, both, programs }

/// Loads the real fonts – without them, tests draw every letter as a box.
Future<void> loadAppFonts() async {
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

/// Shows one screen of the real app in [language]. [capture] runs while it is visible.
Future<void> showShot(
  WidgetTester tester,
  Shot shot,
  S language, {
  Size size = const Size(360, 720),
  double textScale = 1,
  bool dark = false,
  bool clock24 = true,
  EdgeInsets safeArea = EdgeInsets.zero,
  Future<void> Function()? capture,
}) async {
  const ratio = 3.0;
  tester.view
    ..devicePixelRatio = ratio
    ..physicalSize = size * ratio
    ..padding = FakeViewPadding(top: safeArea.top * ratio, bottom: safeArea.bottom * ratio);
  tester.platformDispatcher
    ..textScaleFactorTestValue = textScale
    ..alwaysUse24HourFormatTestValue = clock24
    ..platformBrightnessTestValue = dark ? Brightness.dark : Brightness.light
    // Doodles and blinking dots stand still – same picture every time.
    ..accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);

  t = language;
  C.dark = dark;
  use24HourClock = clock24;

  Run run(Machine m, int program, {required int ago}) {
    final p = defaultPrograms[m]![program];
    // 20 s of slack, so a countdown never lands on the edge of a minute.
    final start = DateTime.now().subtract(Duration(minutes: ago, seconds: -20));
    return Run(machine: m, programName: p.name, start: start, end: start.add(Duration(minutes: p.minutes)));
  }

  final wash = defaultPrograms[Machine.wash]![0].minutes;
  final runs = switch (shot) {
    Shot.running => [run(Machine.wash, 0, ago: wash ~/ 3)],
    Shot.done => [run(Machine.wash, 0, ago: wash + 4)],
    Shot.both => [run(Machine.wash, 0, ago: wash ~/ 3), run(Machine.dry, 1, ago: 14)],
    _ => <Run>[],
  };
  SharedPreferences.setMockInitialValues({'runs.v1': jsonEncode([for (final r in runs) r.toJson()])});
  FlutterSecureStorage.setMockInitialValues({});
  final ha = await HomeAssistant.load(send: (_, _) async => const HaResponse(200, {'ok': true}));
  final store = await WashStore.load();

  await tester.pumpWidget(StoreScope(store: store, child: const WashApp()));
  await tester.pump(const Duration(seconds: 1));
  final nav = navigatorKey.currentState!;
  switch (shot) {
    case Shot.start:
      nav.push(MaterialPageRoute<void>(builder: (_) => const StartScreen(machine: Machine.wash)));
    case Shot.running || Shot.done:
      nav.push(MaterialPageRoute<void>(builder: (_) => const MachineFlow(machine: Machine.wash)));
    case Shot.programs:
      showProgramsSheet(nav.context);
    case Shot.idle || Shot.both:
      break;
  }
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
  await capture?.call();

  await tester.pumpWidget(const SizedBox());
  store.dispose();
  ha.dispose();
  t = S.all.first;
  C.dark = false;
  use24HourClock = true;
}
