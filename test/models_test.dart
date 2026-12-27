import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:wash/l10n.dart';
import 'package:wash/l10n/de.dart';
import 'package:wash/l10n/en.dart';
import 'package:wash/l10n/fr.dart';
import 'package:wash/l10n/pt.dart';
import 'package:wash/models.dart';

void main() {
  final start = DateTime(2026, 11, 15, 12, 0);
  final run = Run(
    machine: Machine.wash,
    programName: 'Bunt 40°',
    start: start,
    end: start.add(const Duration(minutes: 100)),
  );

  group('Run', () {
    test('time left and progress', () {
      final halfway = start.add(const Duration(minutes: 50));
      expect(run.remaining(halfway), const Duration(minutes: 50));
      expect(run.progress(halfway), closeTo(0.5, 0.001));
      expect(run.isDone(halfway), isFalse);
    });

    test('after the end: nothing left, progress 1, done', () {
      final later = start.add(const Duration(hours: 3));
      expect(run.remaining(later), Duration.zero);
      expect(run.progress(later), 1.0);
      expect(run.isDone(later), isTrue);
    });

    test('before the start: progress 0', () {
      expect(run.progress(start.subtract(const Duration(minutes: 5))), 0.0);
    });

    test('genau am Ende gilt als fertig', () {
      expect(run.isDone(run.end), isTrue);
    });

    test('duration 0 does not divide by 0', () {
      final zero = Run(machine: Machine.dry, programName: 'x', start: start, end: start);
      expect(zero.progress(start), 1.0);
    });

    test('JSON round trip', () {
      final back = Run.fromJson(run.toJson());
      expect(back.machine, run.machine);
      expect(back.programName, run.programName);
      expect(back.start, run.start);
      expect(back.end, run.end);
    });
  });

  group('Program', () {
    test('JSON round trip', () {
      const p = Program('Handtücher 60°', 130);
      final back = Program.fromJson(p.toJson());
      expect(back.name, p.name);
      expect(back.minutes, p.minutes);
    });

    test('copyWith only changes what is given', () {
      const p = Program('Bunt 40°', 105);
      expect(p.copyWith(minutes: 90).name, 'Bunt 40°');
      expect(p.copyWith(name: 'Bunt').minutes, 105);
    });

    test('je Maschine zwei Standardprogramme', () {
      for (final m in Machine.values) {
        expect(defaultPrograms[m], hasLength(2));
      }
    });
  });

  group('Formatting', () {
    tearDown(() => use24HourClock = true);

    test('duration', () {
      expect(formatDuration(105), '1:45 h');
      expect(formatDuration(60), '1:00 h');
      expect(formatDuration(15), '0:15 h');
    });

    test('24-hour clock', () {
      expect(formatClock(DateTime(2026, 1, 1, 9, 5)), '09:05');
      expect(formatClock(DateTime(2026, 1, 1, 23, 59)), '23:59');
    });

    test('12-hour clock', () {
      use24HourClock = false;
      expect(formatClock(DateTime(2026, 1, 1, 0, 5)), '12:05\u00a0AM');
      expect(formatClock(DateTime(2026, 1, 1, 9, 5)), '9:05\u00a0AM');
      expect(formatClock(DateTime(2026, 1, 1, 12, 0)), '12:00\u00a0PM');
      expect(formatClock(DateTime(2026, 1, 1, 23, 59)), '11:59\u00a0PM');
    });
  });

  group('Languages', () {
    tearDown(() => t = const En());

    test('English: texts, units and starter programs', () {
      t = const En();
      expect(Machine.wash.label, 'Washer');
      expect(Machine.dry.label, 'Dryer');
      expect(defaultPrograms[Machine.wash]!.first.name, 'Colours 40°');
      expect(t.shortcut(Machine.dry, 'Cotton'), 'Dry Cotton');
    });

    test('German: texts, units and starter programs', () {
      t = const De();
      expect(Machine.wash.label, 'Waschmaschine');
      expect(formatDuration(105), '1:45 Std');
      expect(defaultPrograms[Machine.dry]!.last.name, 'Pflegeleicht');
      expect(t.shortcut(Machine.wash, 'Bunt 40°'), 'Bunt 40° waschen');
    });

    test('every language is complete and fits the app', () {
      final codes = [for (final s in S.all) s.code];
      expect(codes.toSet(), hasLength(codes.length));
      for (final s in [...S.all, const EnUs()]) {
        t = s;
        expect(s.nudges, hasLength(5), reason: s.code);
        for (final m in Machine.values) {
          expect(defaultPrograms[m], hasLength(2), reason: s.code);
          for (final p in defaultPrograms[m]!) {
            expect(p.name.length, lessThanOrEqualTo(18), reason: '${s.code}: ${p.name}');
          }
          // Bold markers come in pairs.
          expect('**'.allMatches(s.runningBody(m, 10)).length, 2, reason: s.code);
          expect('**'.allMatches(s.doneBody(m)).length, 2, reason: s.code);
        }
        expect('**'.allMatches(s.startBody).length, 2, reason: s.code);
        for (final title in [s.homeDoneTitle, s.homeBothTitle, s.homeOneTitle, s.homeIdleTitle, s.startTitle, s.relaxTitle, s.basementTitle]) {
          expect(title.split('\n'), hasLength(2), reason: '${s.code}: $title');
        }
      }
    });

    test('picks the first preferred language wa:sh speaks', () {
      expect(S.forLocales(const [Locale('de', 'AT')]), same(const De()));
      expect(S.forLocales(const [Locale('pt', 'BR')]), same(const Pt()));
      expect(S.forLocales(const [Locale('en', 'GB')]), same(const En()));
      expect(S.forLocales(const [Locale('en', 'US')]), same(const EnUs()));
      expect(S.forLocales(const [Locale('sv'), Locale('fr', 'CH'), Locale('en')]), same(const Fr()));
      expect(S.forLocales(const [Locale('sv')]), same(const En()));
      expect(S.forLocales(null), same(const En()));
    });
  });
}
