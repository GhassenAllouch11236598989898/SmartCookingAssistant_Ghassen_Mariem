import 'ingredient.dart';

/// Model representing the result of a scan operation (image labeling or OCR).
class ScanResult {
  final String id;
  final ScanType type;
  final List<Ingredient> detectedIngredients;
  final String? ocrText;
  final String? imagePath;
  final DateTime timestamp;

  ScanResult({
    required this.id,
    required this.type,
    this.detectedIngredients = const [],
    this.ocrText,
    this.imagePath,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Create from a Map (for JSON deserialization).
  factory ScanResult.fromJson(Map<String, dynamic> json) {
    return ScanResult(
      id: json['id'] as String,
      type: ScanType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => ScanType.imageLabeling,
      ),
      detectedIngredients: (json['detectedIngredients'] as List?)
              ?.map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      ocrText: json['ocrText'] as String?,
      imagePath: json['imagePath'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Convert to a Map (for JSON serialization).
  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'detectedIngredients':
            detectedIngredients.map((e) => e.toJson()).toList(),
        'ocrText': ocrText,
        'imagePath': imagePath,
        'timestamp': timestamp.toIso8601String(),
      };
}

/// Types of scan operations.
enum ScanType {
  imageLabeling,
  textRecognition,
}
