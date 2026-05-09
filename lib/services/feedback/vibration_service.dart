import 'package:vibration/vibration.dart';

/// Service for haptic/vibration feedback.
class VibrationService {
  /// Trigger a short vibration.
  Future<void> vibrate() async {
    try {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        Vibration.vibrate(duration: 100);
      }
    } catch (e) {
      // Vibration not available, fail silently
    }
  }

  /// Trigger a success vibration pattern.
  Future<void> vibrateSuccess() async {
    try {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        Vibration.vibrate(pattern: [0, 100, 50, 100]);
      }
    } catch (e) {
      // Vibration not available, fail silently
    }
  }

  /// Trigger a light tap vibration.
  Future<void> vibrateTap() async {
    try {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        Vibration.vibrate(duration: 50);
      }
    } catch (e) {
      // Vibration not available, fail silently
    }
  }

  /// Cancel any ongoing vibration.
  void cancel() {
    try {
      Vibration.cancel();
    } catch (e) {
      // Ignore
    }
  }
}
