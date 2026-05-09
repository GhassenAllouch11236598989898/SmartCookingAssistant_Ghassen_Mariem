import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

/// Service for extracting text from images using ML Kit Text Recognition.
class TextRecognitionService {
  TextRecognizer? _textRecognizer;

  /// Initialize the text recognizer.
  void _initRecognizer() {
    _textRecognizer ??= TextRecognizer(script: TextRecognitionScript.latin);
  }

  /// Process an image file and return recognized text.
  Future<String> processImage(File imageFile) async {
    _initRecognizer();

    final inputImage = InputImage.fromFile(imageFile);
    final recognizedText = await _textRecognizer!.processImage(inputImage);

    return recognizedText.text;
  }

  /// Process an image and return structured text blocks.
  Future<List<TextBlock>> processImageBlocks(File imageFile) async {
    _initRecognizer();

    final inputImage = InputImage.fromFile(imageFile);
    final recognizedText = await _textRecognizer!.processImage(inputImage);

    return recognizedText.blocks;
  }

  /// Extract potential ingredient names from OCR text.
  /// Splits text by common delimiters and cleans up results.
  List<String> extractIngredientNames(String text) {
    // Split by common delimiters: newline, comma, bullet points, dashes
    final lines = text
        .split(RegExp(r'[\n,•\-–—]'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty && line.length > 1 && line.length < 50)
        .toList();

    return lines;
  }

  /// Close the recognizer and release resources.
  void dispose() {
    _textRecognizer?.close();
    _textRecognizer = null;
  }
}
