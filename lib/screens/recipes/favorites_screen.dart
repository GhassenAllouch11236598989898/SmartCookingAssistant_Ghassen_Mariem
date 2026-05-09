import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/recipe_provider.dart';
import '../../widgets/common/empty_state_widget.dart';
import '../../widgets/recipe/recipe_card.dart';

/// Screen displaying saved favorite recipes.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.favorites)),
      body: Consumer2<FavoritesProvider, RecipeProvider>(
        builder: (context, favProvider, recipeProvider, _) {
          if (favProvider.favorites.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.favorite_border,
              title: 'No favorites yet',
              subtitle: 'Save recipes you love to find them quickly here',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: favProvider.favorites.length,
            itemBuilder: (context, index) {
              final recipe = favProvider.favorites[index];
              return Dismissible(
                key: Key(recipe.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.red,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => favProvider.removeFavorite(recipe.id),
                child: RecipeCard(
                  recipe: recipe,
                  isFavorite: true,
                  onFavorite: () => favProvider.toggleFavorite(recipe),
                  onTap: () {
                    recipeProvider.selectRecipe(recipe);
                    Navigator.pushNamed(context, AppRoutes.recipeDetail);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
