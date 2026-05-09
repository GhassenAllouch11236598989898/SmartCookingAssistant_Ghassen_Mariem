import 'package:google_mlkit_translation/google_mlkit_translation.dart';

/// Service for translating text using ML Kit On-Device Translation.
class TranslationService {
  final Map<String, OnDeviceTranslator> _translators = {};

  /// Translate text from source language to target language.
  /// Language codes: 'en', 'fr', 'ar'
  Future<String> translate(
    String text, {
    required String fromLanguage,
    required String toLanguage,
  }) async {
    if (fromLanguage == toLanguage) return text;
    if (text.trim().isEmpty) return text;

    final key = '${fromLanguage}_$toLanguage';

    if (!_translators.containsKey(key)) {
      _translators[key] = OnDeviceTranslator(
        sourceLanguage: _getTranslateLanguage(fromLanguage),
        targetLanguage: _getTranslateLanguage(toLanguage),
      );
    }

    try {
      final translated = await _translators[key]!.translateText(text);
      return translated;
    } catch (e) {
      // If translation model is not downloaded yet, return original
      return '$text (translation unavailable)';
    }
  }

  /// Convert language code to TranslateLanguage.
  TranslateLanguage _getTranslateLanguage(String code) {
    switch (code) {
      case 'fr':
        return TranslateLanguage.french;
      case 'ar':
        return TranslateLanguage.arabic;
      case 'en':
      default:
        return TranslateLanguage.english;
    }
  }

  /// Close all translators and release resources.
  void dispose() {
    for (final translator in _translators.values) {
      translator.close();
    }
    _translators.clear();
  }
}
