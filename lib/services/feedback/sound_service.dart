import 'package:audioplayers/audioplayers.dart';

/// Service for playing sound effects in the app.
class SoundService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  /// Play a success sound effect.
  Future<void> playSuccess() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/success.mp3'));
    } catch (e) {
      // Sound file not available, fail silently
    }
  }

  /// Play a scan sound effect.
  Future<void> playScan() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/scan.mp3'));
    } catch (e) {
      // Sound file not available, fail silently
    }
  }

  /// Play a click/tap sound effect.
  Future<void> playClick() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/click.mp3'));
    } catch (e) {
      // Sound file not available, fail silently
    }
  }

  /// Dispose the audio player.
  void dispose() {
    _audioPlayer.dispose();
  }
}
