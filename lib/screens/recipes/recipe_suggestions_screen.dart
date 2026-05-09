import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../providers/scan_provider.dart';
import '../../providers/recipe_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/common/empty_state_widget.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/recipe/recipe_card.dart';
import '../../widgets/recipe/ingredient_chip.dart';

/// Screen displaying recipe suggestions based on detected ingredients.
class RecipeSuggestionsScreen extends StatefulWidget {
  const RecipeSuggestionsScreen({super.key});

  @override
  State<RecipeSuggestionsScreen> createState() =>
      _RecipeSuggestionsScreenState();
}

class _RecipeSuggestionsScreenState extends State<RecipeSuggestionsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAndSuggest();
    });
  }

  Future<void> _loadAndSuggest() async {
    final recipeProvider =
        Provider.of<RecipeProvider>(context, listen: false);
    final scanProvider = Provider.of<ScanProvider>(context, listen: false);

    await recipeProvider.loadRecipes();

    final ingredientNames =
        scanProvider.detectedIngredients.map((e) => e.name).toList();
    if (ingredientNames.isNotEmpty) {
      recipeProvider.getSuggestions(ingredientNames);
    } else {
      // Show all recipes if no ingredients detected
      recipeProvider.getSuggestions([]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.recipeSuggestions)),
      body: Consumer3<RecipeProvider, ScanProvider, FavoritesProvider>(
        builder: (context, recipeProvider, scanProvider, favProvider, _) {
          if (recipeProvider.isLoading) {
            return const LoadingWidget(message: 'Loading recipes...');
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Selected ingredients chips
              if (scanProvider.detectedIngredients.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Ingredients:',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: scanProvider.detectedIngredients
                            .map((i) =>
                                IngredientChip(label: i.name, isSelected: true))
                            .toList(),
                      ),
                    ],
                  ),
                ),

              // Filters
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'All',
                      isSelected: recipeProvider.categoryFilter == 'all',
                      onTap: () {
                        recipeProvider.setCategoryFilter('all');
                        _loadAndSuggest();
                      },
                    ),
                    _FilterChip(
                      label: 'Main',
                      isSelected: recipeProvider.categoryFilter == 'main',
                      onTap: () {
                        recipeProvider.setCategoryFilter('main');
                        _loadAndSuggest();
                      },
                    ),
                    _FilterChip(
                      label: 'Dessert',
                      isSelected: recipeProvider.categoryFilter == 'dessert',
                      onTap: () {
                        recipeProvider.setCategoryFilter('dessert');
                        _loadAndSuggest();
                      },
                    ),
                    _FilterChip(
                      label: 'Salad',
                      isSelected: recipeProvider.categoryFilter == 'salad',
                      onTap: () {
                        recipeProvider.setCategoryFilter('salad');
                        _loadAndSuggest();
                      },
                    ),
                    _FilterChip(
                      label: 'Breakfast',
                      isSelected: recipeProvider.categoryFilter == 'breakfast',
                      onTap: () {
                        recipeProvider.setCategoryFilter('breakfast');
                        _loadAndSuggest();
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Recipe list
              Expanded(
                child: recipeProvider.suggestedRecipes.isEmpty
                    ? const EmptyStateWidget(
                        icon: Icons.restaurant,
                        title: AppStrings.noRecipesFound,
                        subtitle: 'Try scanning more ingredients',
                      )
                    : ListView.builder(
                        itemCount: recipeProvider.suggestedRecipes.length,
                        itemBuilder: (context, index) {
                          final recipe =
                              recipeProvider.suggestedRecipes[index];
                          final matchPct =
                              scanProvider.detectedIngredients.isNotEmpty
                                  ? Helpers.calculateMatchPercentage(
                                      scanProvider.detectedIngredients
                                          .map((e) => e.name)
                                          .toList(),
                                      recipe.ingredients,
                                    )
                                  : null;
                          return RecipeCard(
                            recipe: recipe,
                            matchPercentage: matchPct,
                            isFavorite: favProvider.isFavorite(recipe.id),
                            onFavorite: () =>
                                favProvider.toggleFavorite(recipe),
                            onTap: () {
                              recipeProvider.selectRecipe(recipe);
                              Navigator.pushNamed(
                                  context, AppRoutes.recipeDetail);
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _FilterChip(
      {required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: AppColors.primary,
        labelStyle:
            TextStyle(color: isSelected ? Colors.white : Colors.grey[700]),
      ),
    );
  }
}
