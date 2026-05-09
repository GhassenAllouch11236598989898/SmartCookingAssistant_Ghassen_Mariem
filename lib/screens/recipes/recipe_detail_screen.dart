import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../providers/recipe_provider.dart';
import '../../providers/scan_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../services/ml/translation_service.dart';
import '../../widgets/recipe/ingredient_chip.dart';

/// Screen showing full recipe details.
class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({super.key});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final TranslationService _translationService = TranslationService();
  bool _isTranslating = false;
  String? _translatedTitle;
  List<String>? _translatedSteps;

  @override
  void dispose() {
    _translationService.dispose();
    super.dispose();
  }

  Future<void> _translateRecipe(String targetLang) async {
    final recipe = Provider.of<RecipeProvider>(context, listen: false)
        .selectedRecipe;
    if (recipe == null) return;

    setState(() => _isTranslating = true);
    try {
      _translatedTitle = await _translationService.translate(
        recipe.title,
        fromLanguage: 'en',
        toLanguage: targetLang,
      );
      _translatedSteps = [];
      for (final step in recipe.steps) {
        final translated = await _translationService.translate(
          step,
          fromLanguage: 'en',
          toLanguage: targetLang,
        );
        _translatedSteps!.add(translated);
      }
    } catch (e) {
      // Translation failed
    }
    setState(() => _isTranslating = false);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<RecipeProvider, ScanProvider, FavoritesProvider>(
      builder: (context, recipeProvider, scanProvider, favProvider, _) {
        final recipe = recipeProvider.selectedRecipe;
        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('No recipe selected')),
          );
        }

        final detectedNames =
            scanProvider.detectedIngredients.map((e) => e.name).toList();
        final missing =
            Helpers.getMissingIngredients(detectedNames, recipe.ingredients);
        final isFav = favProvider.isFavorite(recipe.id);

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              // App bar with image
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    _translatedTitle ?? recipe.title,
                    style: const TextStyle(fontSize: 16),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primaryLight,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: const Center(
                      child: Icon(Icons.restaurant_menu,
                          size: 64, color: Colors.white54),
                    ),
                  ),
                ),
                actions: [
                  // Favorite button
                  IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    ),
                    onPressed: () => favProvider.toggleFavorite(recipe),
                  ),
                  // Translate button
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.translate),
                    onSelected: _translateRecipe,
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                          value: 'fr', child: Text('Français')),
                      const PopupMenuItem(
                          value: 'en', child: Text('English')),
                      const PopupMenuItem(
                          value: 'ar', child: Text('العربية')),
                    ],
                  ),
                ],
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_isTranslating)
                        const LinearProgressIndicator(color: AppColors.primary),

                      // Quick info
                      Row(
                        children: [
                          _InfoBadge(
                            icon: Icons.timer,
                            label: '${recipe.prepTimeMinutes} min',
                          ),
                          const SizedBox(width: 12),
                          _InfoBadge(
                            icon: Helpers.getDifficultyIcon(recipe.difficulty),
                            label: Helpers.getDifficultyLabel(recipe.difficulty),
                          ),
                          if (recipe.isVegetarian) ...[
                            const SizedBox(width: 12),
                            const _InfoBadge(
                              icon: Icons.eco,
                              label: 'Vegetarian',
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Description
                      if (recipe.description.isNotEmpty) ...[
                        Text(recipe.description,
                            style: Theme.of(context).textTheme.bodyLarge),
                        const SizedBox(height: 20),
                      ],

                      // Ingredients
                      Text(
                        AppStrings.ingredients,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: recipe.ingredients.map((ing) {
                          final isMissing = missing.contains(ing);
                          return IngredientChip(
                            label: ing,
                            isMissing: isMissing,
                            isSelected: !isMissing,
                          );
                        }).toList(),
                      ),

                      // Missing ingredients
                      if (missing.isNotEmpty && detectedNames.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.missingIngredients,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(missing.join(', '),
                            style: const TextStyle(color: AppColors.error)),
                      ],

                      const SizedBox(height: 24),

                      // Steps
                      Text(
                        AppStrings.steps,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      ...(_translatedSteps ?? recipe.steps)
                          .asMap()
                          .entries
                          .map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    '${entry.key + 1}',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(entry.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(label,
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
