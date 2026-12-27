import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wash/l10n.dart';
import 'package:wash/l10n/en.dart';
import 'package:wash/main.dart';

import '../../test/support/app_harness.dart';

/// Renders the screenshots for README, website and stores from the real app
/// code, in every language:
/// `flutter test tool/screenshots/screenshots_test.dart`
///
/// Writes to fastlane/metadata/android/<locale>/images/phoneScreenshots/ –
/// F-Droid and Google Play pick them up from there.
const locales = {
  'en-US': 'en',
  'de-DE': 'de',
  'es-ES': 'es',
  'fr-FR': 'fr',
  'it-IT': 'it',
  'nl-NL': 'nl',
  'pl-PL': 'pl',
  'pt-BR': 'pt',
};

const order = [Shot.both, Shot.start, Shot.running, Shot.done, Shot.programs];

void main() {
  setUpAll(loadAppFonts);

  Future<void> save(WidgetTester tester, String path) async {
    final view = tester.renderObject(find.byType(WashApp));
    var node = view;
    while (!node.isRepaintBoundary) {
      node = node.parent!;
    }
    await tester.runAsync(() async {
      final layer = node.debugLayer! as OffsetLayer;
      final image = await layer.toImage(node.paintBounds, pixelRatio: node is RenderView ? 1 : 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File(path)
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  for (final MapEntry(key: locale, value: code) in locales.entries) {
    final S language = locale == 'en-US' ? const EnUs() : S.all.firstWhere((s) => s.code == code);
    for (final (i, shot) in order.indexed) {
      testWidgets('$locale ${shot.name}', (tester) async {
        await showShot(
          tester,
          shot,
          language,
          clock24: locale != 'en-US',
          safeArea: const EdgeInsets.only(top: 28, bottom: 16),
          capture: () => save(tester, 'fastlane/metadata/android/$locale/images/phoneScreenshots/${i + 1}_${shot.name}.png'),
        );
      });
    }
  }

  testWidgets('dark', (tester) async {
    await showShot(
      tester,
      Shot.both,
      const EnUs(),
      dark: true,
      clock24: false,
      safeArea: const EdgeInsets.only(top: 28, bottom: 16),
      capture: () => save(tester, 'fastlane/metadata/android/en-US/images/phoneScreenshots/6_dark.png'),
    );
  });
}
