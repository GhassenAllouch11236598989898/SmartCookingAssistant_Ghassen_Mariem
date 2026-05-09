import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Service for local storage operations using SharedPreferences.
class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // --- Generic methods ---

  /// Save a string value.
  Future<bool> setString(String key, String value) =>
      _prefs.setString(key, value);

  /// Get a string value.
  String? getString(String key) => _prefs.getString(key);

  /// Save a boolean value.
  Future<bool> setBool(String key, bool value) => _prefs.setBool(key, value);

  /// Get a boolean value.
  bool getBool(String key, {bool defaultValue = false}) =>
      _prefs.getBool(key) ?? defaultValue;

  /// Save a JSON list.
  Future<bool> setJsonList(String key, List<Map<String, dynamic>> list) {
    final jsonString = jsonEncode(list);
    return _prefs.setString(key, jsonString);
  }

  /// Get a JSON list.
  List<Map<String, dynamic>> getJsonList(String key) {
    final jsonString = _prefs.getString(key);
    if (jsonString == null) return [];
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.cast<Map<String, dynamic>>();
  }

  /// Remove a key.
  Future<bool> remove(String key) => _prefs.remove(key);

  /// Clear all stored data.
  Future<bool> clear() => _prefs.clear();

  // --- Storage keys ---
  static const String keyHistory = 'history_items';
  static const String keyFavorites = 'favorite_recipes';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language_code';
  static const String keySoundEnabled = 'sound_enabled';
  static const String keyVibrationEnabled = 'vibration_enabled';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyOnboardingComplete = 'onboarding_complete';
}
