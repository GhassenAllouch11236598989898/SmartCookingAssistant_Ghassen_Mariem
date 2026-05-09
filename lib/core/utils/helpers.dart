import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Utility helper functions used across the app.
class Helpers {
  Helpers._();

  /// Format a DateTime to a readable string.
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy, HH:mm').format(date);
  }

  /// Format confidence score as percentage string.
  static String formatConfidence(double confidence) {
    return '${(confidence * 100).toStringAsFixed(1)}%';
  }

  /// Calculate match percentage between detected ingredients and recipe ingredients.
  static double calculateMatchPercentage(
    List<String> detected,
    List<String> recipeIngredients,
  ) {
    if (recipeIngredients.isEmpty) return 0.0;
    final detectedLower = detected.map((e) => e.toLowerCase()).toSet();
    int matched = 0;
    for (final ingredient in recipeIngredients) {
      if (detectedLower.any((d) => ingredient.toLowerCase().contains(d) || d.contains(ingredient.toLowerCase()))) {
        matched++;
      }
    }
    return matched / recipeIngredients.length;
  }

  /// Get missing ingredients from a recipe.
  static List<String> getMissingIngredients(
    List<String> detected,
    List<String> recipeIngredients,
  ) {
    final detectedLower = detected.map((e) => e.toLowerCase()).toSet();
    return recipeIngredients.where((ingredient) {
      return !detectedLower.any((d) =>
          ingredient.toLowerCase().contains(d) ||
          d.contains(ingredient.toLowerCase()));
    }).toList();
  }

  /// Show a snackbar message.
  static void showSnackBar(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  /// Get a difficulty label from a numeric level.
  static String getDifficultyLabel(int level) {
    switch (level) {
      case 1:
        return 'Easy';
      case 2:
        return 'Medium';
      case 3:
        return 'Hard';
      default:
        return 'Unknown';
    }
  }

  /// Get an icon for difficulty level.
  static IconData getDifficultyIcon(int level) {
    switch (level) {
      case 1:
        return Icons.sentiment_satisfied;
      case 2:
        return Icons.sentiment_neutral;
      case 3:
        return Icons.local_fire_department;
      default:
        return Icons.help_outline;
    }
  }

  /// Get the locale name for display.
  static String getLanguageName(String code) {
    switch (code) {
      case 'en':
        return 'English';
      case 'fr':
        return 'Français';
      case 'ar':
        return 'العربية';
      default:
        return code;
    }
  }
}
