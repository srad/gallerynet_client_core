import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Areas of the app a log line can come from.
///
/// An enum rather than free-form strings so the set stays closed and every
/// channel is greppable — `adb logcat -s flutter | grep '\[trash\]'`.
enum LogChannel { sync, trash, favorite, backup, upload, auth, ui, db, net }

/// Severity, with the numeric levels `dart:developer` expects (the
/// `package:logging` scale, which DevTools renders).
enum LogLevel {
  debug('D', 500),
  info('I', 800),
  warn('W', 900),
  error('E', 1000);

  const LogLevel(this.tag, this.severity);

  final String tag;
  final int severity;
}

/// Application logging.
///
/// Writes every record to **two** sinks, because neither one alone covers the
/// two ways this app gets debugged:
///
/// - `developer.log` — structured, with error/stack objects intact. Reaches the
///   VM service, so DevTools and `flutter logs` see it. It is a VM native with
///   no stdout path, so **`adb logcat` never sees it**.
/// - `debugPrint` — plain text through `print`, which the engine forwards to
///   logcat under the `flutter` tag in debug *and* release. This is what makes
///   `adb logcat -s flutter` useful on a device that is not attached to a
///   running `flutter run`.
///
/// Never log the session token. Ids, counts and file paths are fine — the
/// backup and sync bugs are unreadable without them.
class AppLog {
  const AppLog._();

  /// Set to false in tests that would otherwise drown in log output.
  static bool enabled = true;

  static void d(LogChannel channel, String message) =>
      _emit(LogLevel.debug, channel, message);

  static void i(LogChannel channel, String message) =>
      _emit(LogLevel.info, channel, message);

  static void w(
    LogChannel channel,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) => _emit(LogLevel.warn, channel, message, error: error, stack: stackTrace);

  static void e(
    LogChannel channel,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _emit(LogLevel.error, channel, message, error: error, stack: stackTrace);

  static void _emit(
    LogLevel level,
    LogChannel channel,
    String message, {
    Object? error,
    StackTrace? stack,
  }) {
    if (!enabled) {
      return;
    }

    developer.log(
      message,
      name: 'gallerynet.${channel.name}',
      level: level.severity,
      error: error,
      stackTrace: stack,
    );

    final line = StringBuffer('${level.tag}/[${channel.name}] $message');
    if (error != null) {
      line.write(' | $error');
    }
    debugPrint(line.toString());
    if (stack != null && level == LogLevel.error) {
      debugPrint(stack.toString());
    }
  }
}
