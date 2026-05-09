import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase/firebase_database_service.dart';

/// Provider for managing the app's theme mode (light/dark/system).
class ThemeProvider extends ChangeNotifier {
  final SharedPreferences _prefs;
  static const String _key = 'theme_mode';
  final FirebaseDatabaseService _firebaseDb = FirebaseDatabaseService();

  ThemeMode _themeMode = ThemeMode.system;

  ThemeProvider(this._prefs) {
    _loadTheme();
  }

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void _loadTheme() {
    final value = _prefs.getString(_key);
    if (value != null) {
      _themeMode = ThemeMode.values.firstWhere(
        (e) => e.name == value,
        orElse: () => ThemeMode.system,
      );
    }
  }

  /// Load theme mode from Firebase (called after login).
  /// Silently skips on platforms where Firebase is not available.
  Future<void> loadThemeFromFirebase() async {
    try {
      final mode = await _firebaseDb.getThemeMode();
      if (mode != null) {
        _themeMode = ThemeMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => _themeMode,
        );
        await _prefs.setString(_key, _themeMode.name);
        notifyListeners();
      }
    } catch (_) {
      // Firebase not available on this platform, skip
    }
  }

  /// Set the theme mode and persist the choice locally and to Firebase.
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _prefs.setString(_key, mode.name);
    // Save to Firebase if user is logged in (skip on desktop where Firebase is unavailable)
    try {
      if (FirebaseAuth.instance.currentUser != null) {
        await _firebaseDb.saveThemeMode(mode.name);
      }
    } catch (_) {
      // Firebase not available on this platform, skip
    }
    notifyListeners();
  }

  /// Toggle between light and dark mode.
  Future<void> toggleTheme() async {
    final newMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(newMode);
  }
}
