import 'package:shared_preferences/shared_preferences.dart';
import 'package:expense_simplified/core/utils/logger.dart';

class SharedPrefs {
  static SharedPreferences? _prefs;

  /// Initialize once in main()
  static Future init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Set String
  static Future<bool> setString(String key, String value) async {
    return await _prefs?.setString(key, value) ?? false;
  }

  /// Get String
  static String? getString(String key, {String? defaultValue}) {
    return _prefs?.getString(key) ?? defaultValue;
  }

  /// Set Int
  static Future<bool> setInt(String key, int value) async {
    return await _prefs?.setInt(key, value) ?? false;
  }

  /// Get Int
  static int? getInt(String key, {int? defaultValue}) {
    return _prefs?.getInt(key) ?? defaultValue;
  }

  /// Set Double
  static Future<bool> setDouble(String key, double value) async {
    return await _prefs?.setDouble(key, value) ?? false;
  }

  /// Get Double
  static double? getDouble(String key, {double? defaultValue}) {
    return _prefs?.getDouble(key) ?? defaultValue;
  }

  /// Set Bool
  static Future<bool> setBool(String key, bool value) async {
    return await _prefs?.setBool(key, value) ?? false;
  }

  /// Get Bool
  static bool? getBool(String key, {bool? defaultValue}) {
    return _prefs?.getBool(key) ?? defaultValue;
  }

  /// Remove key
  static Future<bool> remove(String key) async {
    return await _prefs?.remove(key) ?? false;
  }

  /// Clear all
  static Future<bool> clear() async {
    Log.d('Clearing Shared Preferences...');
    return await _prefs?.clear() ?? false;
  }
}
