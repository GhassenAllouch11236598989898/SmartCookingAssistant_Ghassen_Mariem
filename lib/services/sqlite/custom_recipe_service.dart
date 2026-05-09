import '../../models/custom_recipe.dart';
import 'custom_recipe_database.dart';

/// Service layer for CustomRecipe CRUD operations.
/// Uses CustomRecipeDatabase internally and exposes a clean API.
class CustomRecipeService {
  final CustomRecipeDatabase _db = CustomRecipeDatabase();

  /// CREATE - Add a new custom recipe.
  Future<CustomRecipe> addRecipe({
    required String title,
    required String ingredients,
    required String instructions,
    required String category,
  }) async {
    final recipe = CustomRecipe(
      title: title,
      ingredients: ingredients,
      instructions: instructions,
      category: category,
    );
    final id = await _db.insertRecipe(recipe);
    return recipe.copyWith(id: id);
  }

  /// READ - List all custom recipes.
  Future<List<CustomRecipe>> listRecipes() async {
    return _db.getRecipes();
  }

  /// UPDATE - Edit an existing custom recipe.
  Future<CustomRecipe> editRecipe(CustomRecipe recipe) async {
    await _db.updateRecipe(recipe);
    return recipe;
  }

  /// DELETE - Remove a custom recipe by id.
  Future<int> removeRecipe(int id) async {
    return _db.deleteRecipe(id);
  }

  /// DELETE ALL - Clear all custom recipes.
  Future<void> clearAllRecipes() async {
    await _db.clearRecipes();
  }
}
