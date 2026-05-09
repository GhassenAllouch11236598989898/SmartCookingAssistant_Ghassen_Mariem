/// Model representing a detected or manually added ingredient.
class Ingredient {
  final String name;
  final double confidence;
  final bool isManuallyAdded;

  Ingredient({
    required this.name,
    this.confidence = 1.0,
    this.isManuallyAdded = false,
  });

  /// Create from a Map (for JSON deserialization).
  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      name: json['name'] as String,
      confidence: (json['confidence'] as num?)?.toDouble() ?? 1.0,
      isManuallyAdded: json['isManuallyAdded'] as bool? ?? false,
    );
  }

  /// Convert to a Map (for JSON serialization).
  Map<String, dynamic> toJson() => {
        'name': name,
        'confidence': confidence,
        'isManuallyAdded': isManuallyAdded,
      };

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Ingredient &&
          runtimeType == other.runtimeType &&
          name.toLowerCase() == other.name.toLowerCase();

  @override
  int get hashCode => name.toLowerCase().hashCode;
}
