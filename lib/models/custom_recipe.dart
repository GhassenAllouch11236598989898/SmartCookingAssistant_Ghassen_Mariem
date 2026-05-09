/// Model representing a user-created custom recipe stored in SQLite.
/// This is the SQLite CRUD entity for the Smart Cooking Assistant.
class CustomRecipe {
  /// SQLite table name
  static const String tableName = 'custom_recipes';

  final int? id;
  final String title;
  final String ingredients;
  final String instructions;
  final String category;
  final String createdAt;

  CustomRecipe({
    this.id,
    required this.title,
    required this.ingredients,
    required this.instructions,
    required this.category,
    String? createdAt,
  }) : createdAt = createdAt ?? DateTime.now().toIso8601String();

  /// Create a CustomRecipe from a SQLite row (Map).
  factory CustomRecipe.fromJson(Map<String, dynamic> json) {
    return CustomRecipe(
      id: json['id'] as int?,
      title: json['title'] as String,
      ingredients: json['ingredients'] as String,
      instructions: json['instructions'] as String,
      category: json['category'] as String,
      createdAt: json['createdAt'] as String,
    );
  }

  /// Convert CustomRecipe to a Map for SQLite insert/update.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'ingredients': ingredients,
      'instructions': instructions,
      'category': category,
      'createdAt': createdAt,
    };
  }

  /// Create a copy with optional new values (for updates).
  CustomRecipe copyWith({
    int? id,
    String? title,
    String? ingredients,
    String? instructions,
    String? category,
    String? createdAt,
  }) {
    return CustomRecipe(
      id: id ?? this.id,
      title: title ?? this.title,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// SQL statement to create the custom_recipes table.
  static String get createTableSql => '''
    CREATE TABLE $tableName (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      ingredients TEXT NOT NULL,
      instructions TEXT NOT NULL,
      category TEXT NOT NULL DEFAULT 'main',
      createdAt TEXT NOT NULL
    )
  ''';

  /// Get a display-friendly category label.
  String get categoryLabel {
    switch (category) {
      case 'main':
        return '🍽️ Main Course';
      case 'dessert':
        return '🍰 Dessert';
      case 'salad':
        return '🥗 Salad';
      case 'breakfast':
        return '🍳 Breakfast';
      case 'snack':
        return '🍿 Snack';
      default:
        return '🍽️ $category';
    }
  }
}
