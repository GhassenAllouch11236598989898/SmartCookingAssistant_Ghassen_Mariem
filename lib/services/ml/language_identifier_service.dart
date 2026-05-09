import 'package:google_mlkit_language_id/google_mlkit_language_id.dart';

/// Service for identifying the language of a text using ML Kit.
class LanguageIdentifierService {
  LanguageIdentifier? _languageIdentifier;

  /// Initialize the language identifier.
  void _initIdentifier() {
    _languageIdentifier ??= LanguageIdentifier(confidenceThreshold: 0.5);
  }

  /// Identify the language of a given text.
  /// Returns a language code string (e.g., 'en', 'fr', 'ar').
  Future<String> identifyLanguage(String text) async {
    _initIdentifier();

    try {
      final language = await _languageIdentifier!.identifyLanguage(text);
      return language; // Returns BCP-47 language code
    } catch (e) {
      return 'und'; // Undetermined
    }
  }

  /// Identify possible languages with confidence scores.
  Future<List<IdentifiedLanguage>> identifyPossibleLanguages(
      String text) async {
    _initIdentifier();

    try {
      return await _languageIdentifier!.identifyPossibleLanguages(text);
    } catch (e) {
      return [];
    }
  }

  /// Close the identifier and release resources.
  void dispose() {
    _languageIdentifier?.close();
    _languageIdentifier = null;
  }
}
