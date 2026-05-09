import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/recipe.dart';
import '../core/utils/helpers.dart';

/// Provider for managing recipes and recipe suggestions.
class RecipeProvider extends ChangeNotifier {
  List<Recipe> _allRecipes = [];
  List<Recipe> _suggestedRecipes = [];
  Recipe? _selectedRecipe;
  bool _isLoading = false;

  // Filters
  String _categoryFilter = 'all';
  int _difficultyFilter = 0; // 0 = all
  bool _vegetarianOnly = false;

  // Getters
  List<Recipe> get allRecipes => _allRecipes;
  List<Recipe> get suggestedRecipes => _suggestedRecipes;
  Recipe? get selectedRecipe => _selectedRecipe;
  bool get isLoading => _isLoading;
  String get categoryFilter => _categoryFilter;
  int get difficultyFilter => _difficultyFilter;
  bool get vegetarianOnly => _vegetarianOnly;

  /// Load recipes from the local JSON dataset.
  Future<void> loadRecipes() async {
    if (_allRecipes.isNotEmpty) return;

    _isLoading = true;
    notifyListeners();

    try {
      final jsonString =
          await rootBundle.loadString('lib/data/recipe_dataset.json');
      final List<dynamic> jsonList = jsonDecode(jsonString);
      _allRecipes = jsonList.map((e) => Recipe.fromJson(e)).toList();
    } catch (e) {
      // Fallback: use DummyRecipes if JSON fails to load
      _allRecipes = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Get recipe suggestions based on detected ingredients.
  void getSuggestions(List<String> detectedIngredients) {
    if (_allRecipes.isEmpty) return;

    _suggestedRecipes = _allRecipes.where((recipe) {
      final matchPct = Helpers.calculateMatchPercentage(
        detectedIngredients,
        recipe.ingredients,
      );
      return matchPct > 0.2; // At least 20% match
    }).toList();

    // Sort by match percentage (highest first)
    _suggestedRecipes.sort((a, b) {
      final matchA = Helpers.calculateMatchPercentage(
          detectedIngredients, a.ingredients);
      final matchB = Helpers.calculateMatchPercentage(
          detectedIngredients, b.ingredients);
      return matchB.compareTo(matchA);
    });

    // Apply filters
    _applyFilters();
    notifyListeners();
  }

  /// Apply current filters to suggested recipes.
  void _applyFilters() {
    if (_categoryFilter != 'all') {
      _suggestedRecipes = _suggestedRecipes
          .where((r) => r.category == _categoryFilter)
          .toList();
    }
    if (_difficultyFilter > 0) {
      _suggestedRecipes = _suggestedRecipes
          .where((r) => r.difficulty == _difficultyFilter)
          .toList();
    }
    if (_vegetarianOnly) {
      _suggestedRecipes =
          _suggestedRecipes.where((r) => r.isVegetarian).toList();
    }
  }

  /// Set category filter.
  void setCategoryFilter(String category) {
    _categoryFilter = category;
    notifyListeners();
  }

  /// Set difficulty filter.
  void setDifficultyFilter(int difficulty) {
    _difficultyFilter = difficulty;
    notifyListeners();
  }

  /// Set vegetarian filter.
  void setVegetarianOnly(bool value) {
    _vegetarianOnly = value;
    notifyListeners();
  }

  /// Select a recipe for detail view.
  void selectRecipe(Recipe recipe) {
    _selectedRecipe = recipe;
    notifyListeners();
  }
}
