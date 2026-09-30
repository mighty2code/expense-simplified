import 'dart:io';
import 'package:flutter/foundation.dart';

class Log {
  static bool showTimestamp = true;
  static String defaultTag = "App";

  // Detect if ANSI is supported (e.g., real terminal, not VSCode Debug Console)
  static final bool _ansiSupported = stdout.supportsAnsiEscapes;

  // ANSI color codes
  static const String _reset = '\x1B[0m';
  static const String _red = '\x1B[31m';
  static const String _yellow = '\x1B[33m';
  static const String _green = '\x1B[32m';
  static const String _blue = '\x1B[34m';
  static const String _gray = '\x1B[90m';

  static void _log(String level, String color, String message, String tag) {
    final time = showTimestamp ? ' - (${DateTime.now()})' : '';

    String logLine;
    if (_ansiSupported) {
      logLine = "$color[$level | $tag]: $message$time$_reset";
    } else {
      logLine = "[$level | $tag]: $message$time";
    }

    debugPrint(logLine);
  }

  static void i(String message, {String? tag}) {
    _log("Info", _green, message, tag ?? defaultTag);
  }

  static void w(String message, {String? tag}) {
    _log("Warning", _yellow, message, tag ?? defaultTag);
  }

  static void e(String message, {String? tag}) {
    _log("Error", _red, message, tag ?? defaultTag);
  }

  static void d(String message, {String? tag}) {
    _log("Debug", _blue, message, tag ?? defaultTag);
  }

  static void v(String message, {String? tag}) {
    _log("Verbose", _gray, message, tag ?? defaultTag);
  }
}
