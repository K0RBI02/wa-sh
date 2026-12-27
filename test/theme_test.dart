import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wash/theme.dart';

void main() {
  tearDown(() => C.dark = false);

  test('dark mode inverts text and surfaces', () {
    C.dark = false;
    final inkLight = C.ink, surfaceLight = C.white;
    C.dark = true;
    expect(C.ink, isNot(inkLight));
    expect(C.white, isNot(surfaceLight));
    // Light on dark: text lighter than the surface
    expect(C.ink.computeLuminance(), greaterThan(C.white.computeLuminance()));
    expect(buildTheme().brightness, Brightness.dark);
  });

  test('light mode: dark text on a light surface', () {
    C.dark = false;
    expect(C.ink.computeLuminance(), lessThan(C.white.computeLuminance()));
    expect(buildTheme().brightness, Brightness.light);
  });

  test('pastel stays light in dark mode, islands use the light set', () {
    C.dark = false;
    final pink = C.pink;
    C.dark = true;
    expect(C.pink, pink);
    expect(Pal.day.ink.computeLuminance(), lessThan(C.pink.computeLuminance()));
  });
}
