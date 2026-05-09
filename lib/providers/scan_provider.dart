import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/ingredient.dart';
import '../models/scan_result.dart';
import '../services/ml/image_labeling_service.dart';
import '../services/ml/text_recognition_service.dart';

/// Provider for managing scan operations (image labeling & OCR).
class ScanProvider extends ChangeNotifier {
  final ImageLabelingService _imageLabelingService = ImageLabelingService();
  final TextRecognitionService _textRecognitionService =
      TextRecognitionService();
  final ImagePicker _imagePicker = ImagePicker();

  // State
  bool _isLoading = false;
  List<Ingredient> _detectedIngredients = [];
  String _ocrText = '';
  File? _selectedImage;
  ScanResult? _lastScanResult;
  String? _errorMessage;

  // Getters
  bool get isLoading => _isLoading;
  List<Ingredient> get detectedIngredients => _detectedIngredients;
  String get ocrText => _ocrText;
  File? get selectedImage => _selectedImage;
  ScanResult? get lastScanResult => _lastScanResult;
  String? get errorMessage => _errorMessage;

  /// Pick an image from camera or gallery.
  Future<File?> pickImage({required ImageSource source}) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        _selectedImage = File(pickedFile.path);
        _errorMessage = null;
        notifyListeners();
        return _selectedImage;
      }
    } catch (e) {
      _errorMessage = 'Failed to pick image: $e';
      notifyListeners();
    }
    return null;
  }

  /// Run image labeling to detect ingredients.
  Future<void> scanIngredients() async {
    if (_selectedImage == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _detectedIngredients =
          await _imageLabelingService.processImage(_selectedImage!);

      _lastScanResult = ScanResult(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: ScanType.imageLabeling,
        detectedIngredients: _detectedIngredients,
        imagePath: _selectedImage!.path,
      );
    } catch (e) {
      _errorMessage = 'Scan failed: $e';
      _detectedIngredients = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Run OCR text recognition.
  Future<void> scanText() async {
    if (_selectedImage == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _ocrText =
          await _textRecognitionService.processImage(_selectedImage!);

      _lastScanResult = ScanResult(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: ScanType.textRecognition,
        ocrText: _ocrText,
        imagePath: _selectedImage!.path,
      );
    } catch (e) {
      _errorMessage = 'Text recognition failed: $e';
      _ocrText = '';
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Extract ingredient names from OCR text.
  List<String> extractIngredientsFromText() {
    return _textRecognitionService.extractIngredientNames(_ocrText);
  }

  /// Add a manually entered ingredient.
  void addIngredient(String name) {
    _detectedIngredients.add(Ingredient(
      name: name,
      isManuallyAdded: true,
    ));
    notifyListeners();
  }

  /// Remove an ingredient.
  void removeIngredient(Ingredient ingredient) {
    _detectedIngredients.remove(ingredient);
    notifyListeners();
  }

  /// Toggle ingredient selection.
  void toggleIngredient(int index) {
    // Simply used for UI selection state (managed in screen)
    notifyListeners();
  }

  /// Clear scan results.
  void clearResults() {
    _detectedIngredients = [];
    _ocrText = '';
    _selectedImage = null;
    _lastScanResult = null;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _imageLabelingService.dispose();
    _textRecognitionService.dispose();
    super.dispose();
  }
}
