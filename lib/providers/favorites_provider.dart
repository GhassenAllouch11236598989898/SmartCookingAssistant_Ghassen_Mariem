import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/recipe.dart';
import '../services/firebase/firebase_database_service.dart';

/// Provider for managing favorite recipes.
class FavoritesProvider extends ChangeNotifier {
  final SharedPreferences _prefs;
  static const String _key = 'favorite_recipes';
  final FirebaseDatabaseService _firebaseDb = FirebaseDatabaseService();

  List<Recipe> _favorites = [];

  FavoritesProvider(this._prefs) {
    _loadFavorites();
  }

  List<Recipe> get favorites => List.unmodifiable(_favorites);

  /// Check if a recipe is in favorites.
  bool isFavorite(String recipeId) {
    return _favorites.any((r) => r.id == recipeId);
  }

  void _loadFavorites() {
    final jsonString = _prefs.getString(_key);
    if (jsonString != null) {
      final List<dynamic> decoded = jsonDecode(jsonString);
      _favorites = decoded
          .map((e) => Recipe.fromJson(e as Map<String, dynamic>))
          .toList();
    }
  }

  Future<void> _saveFavorites() async {
    final jsonString = jsonEncode(_favorites.map((e) => e.toJson()).toList());
    await _prefs.setString(_key, jsonString);
  }

  bool get _isLoggedIn {
    try {
      return FirebaseAuth.instance.currentUser != null;
    } catch (_) {
      return false; // Firebase not available on this platform
    }
  }

  /// Toggle a recipe as favorite.
  Future<void> toggleFavorite(Recipe recipe) async {
    if (isFavorite(recipe.id)) {
      _favorites.removeWhere((r) => r.id == recipe.id);
      if (_isLoggedIn) {
        await _firebaseDb.removeFavoriteRecipe(recipe.id);
      }
    } else {
      _favorites.add(recipe);
      if (_isLoggedIn) {
        await _firebaseDb.saveFavoriteRecipe(recipe);
      }
    }
    await _saveFavorites();
    notifyListeners();
  }

  /// Remove a recipe from favorites.
  Future<void> removeFavorite(String recipeId) async {
    _favorites.removeWhere((r) => r.id == recipeId);
    await _saveFavorites();
    if (_isLoggedIn) {
      await _firebaseDb.removeFavoriteRecipe(recipeId);
    }
    notifyListeners();
  }

  /// Clear all favorites.
  Future<void> clearFavorites() async {
    _favorites.clear();
    await _prefs.remove(_key);
    notifyListeners();
  }
}
