import 'dart:convert';
import 'package:flutter/services.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AppTranslations — pure Dart i18n helper (no GetX).
//
// Usage:
//   await AppTranslations.load(['assets/lang/en.json', 'assets/lang/es.json']);
//   final label = AppTranslations.get('hello', 'en'); // → 'Hello'
//
// To wire with the MaterialApp localization system, replace .tr calls
// with AppTranslations.get(key, locale).
// ─────────────────────────────────────────────────────────────────────────────

class AppTranslations {
  static Map<String, Map<String, String>> _translations = {};

  /// Load one or more language JSON asset files.
  /// [assetPaths] is a map of locale → asset path.
  /// Example: {'en': 'assets/lang/en.json', 'es': 'assets/lang/es.json'}
  static Future<void> load(Map<String, String> assetPaths) async {
    _translations = {};
    for (final entry in assetPaths.entries) {
      try {
        final raw = await rootBundle.loadString(entry.value);
        _translations[entry.key] = Map<String, String>.from(json.decode(raw));
      } catch (_) {
        _translations[entry.key] = {};
      }
    }
  }

  /// Returns the translated string for [key] in [locale].
  /// Falls back to [key] itself if not found.
  static String get(String key, String locale) {
    return _translations[locale]?[key] ?? key;
  }

  /// Returns all loaded locales.
  static List<String> get locales => _translations.keys.toList();
}
