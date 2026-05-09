/// Model representing a recipe.
class Recipe {
  final String id;
  final String title;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final int prepTimeMinutes;
  final int difficulty; // 1 = Easy, 2 = Medium, 3 = Hard
  final String category; // main, dessert, salad, breakfast, snack
  final bool isVegetarian;
  final String imageUrl;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.prepTimeMinutes,
    required this.difficulty,
    required this.category,
    this.isVegetarian = false,
    this.imageUrl = '',
  });

  /// Create from a Map (for JSON deserialization).
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      ingredients: List<String>.from(json['ingredients'] as List),
      steps: List<String>.from(json['steps'] as List),
      prepTimeMinutes: json['prepTimeMinutes'] as int? ?? 30,
      difficulty: json['difficulty'] as int? ?? 1,
      category: json['category'] as String? ?? 'main',
      isVegetarian: json['isVegetarian'] as bool? ?? false,
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  /// Convert to a Map (for JSON serialization).
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'ingredients': ingredients,
        'steps': steps,
        'prepTimeMinutes': prepTimeMinutes,
        'difficulty': difficulty,
        'category': category,
        'isVegetarian': isVegetarian,
        'imageUrl': imageUrl,
      };
}
