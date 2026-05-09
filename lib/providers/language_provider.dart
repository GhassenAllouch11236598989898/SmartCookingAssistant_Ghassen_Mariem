import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for managing the app's display language.
class LanguageProvider extends ChangeNotifier {
  final SharedPreferences _prefs;
  static const String _key = 'language_code';

  Locale _locale = const Locale('en');

  LanguageProvider(this._prefs) {
    _loadLanguage();
  }

  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;

  void _loadLanguage() {
    final code = _prefs.getString(_key);
    if (code != null) {
      _locale = Locale(code);
    }
  }

  /// Set the app language and persist the choice.
  Future<void> setLanguage(String languageCode) async {
    _locale = Locale(languageCode);
    await _prefs.setString(_key, languageCode);
    notifyListeners();
  }

  /// Get all supported locales.
  static List<Map<String, String>> get supportedLanguages => [
        {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
        {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
        {'code': 'ar', 'name': 'العربية', 'flag': '🇸🇦'},
      ];
}
