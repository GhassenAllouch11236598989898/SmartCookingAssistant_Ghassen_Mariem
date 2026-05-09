import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for general app settings (sound, vibration, notifications).
class SettingsProvider extends ChangeNotifier {
  final SharedPreferences _prefs;

  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _notificationsEnabled = true;
  bool _onboardingComplete = false;

  SettingsProvider(this._prefs) {
    _loadSettings();
  }

  // Getters
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get onboardingComplete => _onboardingComplete;

  void _loadSettings() {
    _soundEnabled = _prefs.getBool('sound_enabled') ?? true;
    _vibrationEnabled = _prefs.getBool('vibration_enabled') ?? true;
    _notificationsEnabled = _prefs.getBool('notifications_enabled') ?? true;
    _onboardingComplete = _prefs.getBool('onboarding_complete') ?? false;
  }

  /// Toggle sound effects.
  Future<void> toggleSound() async {
    _soundEnabled = !_soundEnabled;
    await _prefs.setBool('sound_enabled', _soundEnabled);
    notifyListeners();
  }

  /// Toggle vibration.
  Future<void> toggleVibration() async {
    _vibrationEnabled = !_vibrationEnabled;
    await _prefs.setBool('vibration_enabled', _vibrationEnabled);
    notifyListeners();
  }

  /// Toggle notifications.
  Future<void> toggleNotifications() async {
    _notificationsEnabled = !_notificationsEnabled;
    await _prefs.setBool('notifications_enabled', _notificationsEnabled);
    notifyListeners();
  }

  /// Mark onboarding as complete.
  Future<void> completeOnboarding() async {
    _onboardingComplete = true;
    await _prefs.setBool('onboarding_complete', true);
    notifyListeners();
  }
}
