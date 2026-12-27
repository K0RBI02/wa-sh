import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Native “running” display for wa:sh.
///
/// * Android: foreground service with bar, countdown and two buttons;
///   on Android 16 as a Live Update with a chip in the status bar.
/// * iOS: Live Activity on the lock screen and in the Dynamic Island
///   (from iOS 16.2, needs the widget extension – see docs/DEVELOPMENT.md).
class WashLive {
  WashLive._();

  static const _channel = MethodChannel('wash/live');
  static bool get _supported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Tap on the display or one of its buttons.
  /// [action] is `null`, `'finish'` or `'overview'`.
  static void Function(String machine, String? action)? onOpen;

  static void init() {
    if (!_supported) return;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'open') _dispatch(call.arguments);
    });
  }

  /// If the app was launched from the display: pass it on now.
  static Future<void> consumeLaunch() async {
    if (!_supported) return;
    try {
      _dispatch(await _channel.invokeMethod<Object?>('launchAction'));
    } catch (e) {
      debugPrint('WashLive: $e');
    }
  }

  static Future<void> start({
    required String machine,
    required String title,
    required String program,
    required DateTime start,
    required DateTime end,
  }) async {
    if (!_supported) return;
    try {
      await _channel.invokeMethod<void>('start', {
        'machine': machine,
        'title': title,
        'program': program,
        'start': start.millisecondsSinceEpoch,
        'end': end.millisecondsSinceEpoch,
      });
    } catch (e) {
      debugPrint('WashLive: $e');
    }
  }

  static Future<void> stop(String machine) async {
    if (!_supported) return;
    try {
      await _channel.invokeMethod<void>('stop', {'machine': machine});
    } catch (e) {
      debugPrint('WashLive: $e');
    }
  }

  /// State of a machine for the home screen widget (Android).
  /// [state]: `idle`, `running` or `finished`.
  static Future<void> updateWidget({
    required String machine,
    required String state,
    String? program,
    DateTime? start,
    DateTime? end,
  }) async {
    if (!_supported || !Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>('widget', {
        'machine': machine,
        'state': state,
        'program': program,
        'start': start?.millisecondsSinceEpoch ?? 0,
        'end': end?.millisecondsSinceEpoch ?? 0,
      });
    } catch (e) {
      debugPrint('WashLive: $e');
    }
  }

  /// Opens the app's notification settings in the system.
  static Future<void> openNotificationSettings() async {
    if (!_supported) return;
    try {
      await _channel.invokeMethod<void>('openNotificationSettings');
    } on PlatformException catch (e) {
      debugPrint('Settings not opened: $e');
    }
  }

  /// `wash://start?machine=wash&program=1` (or `&minutes=90&name=…`) –
  /// link or NFC sticker at the machine.
  static void Function(String machine, {int? program, int? minutes, String? name})? onStartLink;

  static void _dispatch(Object? data) {
    if (data is! Map) return;
    final machine = data['machine'];
    if (machine is! String) return;
    final action = data['action'];
    if (action == 'start') {
      onStartLink?.call(
        machine,
        program: int.tryParse('${data['program']}'),
        minutes: int.tryParse('${data['minutes']}'),
        name: data['name'] is String ? data['name'] as String : null,
      );
      return;
    }
    onOpen?.call(machine, action is String && action.isNotEmpty ? action : null);
  }
}
