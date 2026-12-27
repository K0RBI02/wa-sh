import 'package:flutter/widgets.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:wash/l10n.dart';
import 'package:wash/l10n/en.dart';

import 'support/app_harness.dart';

/// Every screen in every language. Text that is too long for its place makes
/// Flutter report an overflow – and fails the test.
void main() {
  setUpAll(loadAppFonts);

  for (final language in [...S.all, const EnUs()]) {
    final name = language is EnUs ? 'en-US' : language.code;
    for (final shot in Shot.values) {
      testWidgets('$name: ${shot.name} fits a small phone', (tester) async {
        await showShot(tester, shot, language, size: const Size(360, 640), clock24: language is! EnUs);
      });
      testWidgets('$name: ${shot.name} fits with large type', (tester) async {
        await showShot(tester, shot, language, size: const Size(412, 892), textScale: 1.3, clock24: language is! EnUs);
      });
    }
  }
}
