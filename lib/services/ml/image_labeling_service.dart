import 'dart:io';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import '../../models/ingredient.dart';

/// Service for detecting ingredients using ML Kit Image Labeling.
class ImageLabelingService {
  ImageLabeler? _imageLabeler;

  /// Initialize the image labeler with default options.
  void _initLabeler() {
    _imageLabeler ??= ImageLabeler(
      options: ImageLabelerOptions(confidenceThreshold: 0.5),
    );
  }

  /// Process an image file and return detected ingredients.
  /// Filters results to keep food-related labels.
  Future<List<Ingredient>> processImage(File imageFile) async {
    _initLabeler();

    final inputImage = InputImage.fromFile(imageFile);
    final labels = await _imageLabeler!.processImage(inputImage);

    // Food-related keywords for filtering
    const foodKeywords = [
      'food', 'fruit', 'vegetable', 'meat', 'dairy', 'bread', 'egg',
      'cheese', 'tomato', 'onion', 'potato', 'carrot', 'apple', 'banana',
      'milk', 'butter', 'rice', 'pasta', 'chicken', 'beef', 'fish',
      'pepper', 'garlic', 'lemon', 'orange', 'lettuce', 'cucumber',
      'mushroom', 'corn', 'bean', 'pea', 'spinach', 'broccoli',
      'strawberry', 'grape', 'watermelon', 'pineapple', 'mango',
      'produce', 'ingredient', 'cooking', 'baking', 'natural foods',
      'citrus', 'berry', 'herb', 'spice', 'sauce', 'oil', 'flour',
      'sugar', 'salt', 'cream', 'yogurt', 'cereal', 'nut',
    ];

    final ingredients = <Ingredient>[];

    for (final label in labels) {
      final labelLower = label.label.toLowerCase();
      // Keep food-related labels or all labels with high confidence
      final isFood = foodKeywords.any((kw) => labelLower.contains(kw));
      if (isFood || label.confidence > 0.7) {
        ingredients.add(Ingredient(
          name: label.label,
          confidence: label.confidence,
        ));
      }
    }

    return ingredients;
  }

  /// Close the labeler and release resources.
  void dispose() {
    _imageLabeler?.close();
    _imageLabeler = null;
  }
}
