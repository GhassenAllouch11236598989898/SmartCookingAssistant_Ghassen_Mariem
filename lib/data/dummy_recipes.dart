import '../models/recipe.dart';

/// Fallback dummy recipes used when JSON dataset fails to load.
class DummyRecipes {
  DummyRecipes._();

  static List<Recipe> get recipes => [
        Recipe(
          id: 'r001',
          title: 'Classic Tomato Pasta',
          description: 'A simple and delicious pasta dish with fresh tomatoes.',
          ingredients: ['pasta', 'tomato', 'garlic', 'onion', 'olive oil', 'basil'],
          steps: [
            'Boil water and cook pasta.',
            'Sauté garlic and onion in olive oil.',
            'Add diced tomatoes and cook for 10 minutes.',
            'Toss pasta with sauce and serve with basil.',
          ],
          prepTimeMinutes: 25,
          difficulty: 1,
          category: 'main',
          isVegetarian: true,
        ),
        Recipe(
          id: 'r002',
          title: 'Egg and Cheese Omelette',
          description: 'A fluffy omelette filled with melted cheese.',
          ingredients: ['egg', 'cheese', 'butter', 'salt', 'pepper'],
          steps: [
            'Whisk eggs with salt and pepper.',
            'Melt butter in a pan.',
            'Pour eggs and add cheese.',
            'Fold and serve.',
          ],
          prepTimeMinutes: 10,
          difficulty: 1,
          category: 'breakfast',
          isVegetarian: true,
        ),
        Recipe(
          id: 'r003',
          title: 'Grilled Cheese Sandwich',
          description: 'A crispy golden grilled cheese sandwich.',
          ingredients: ['bread', 'cheese', 'butter'],
          steps: [
            'Butter the bread.',
            'Add cheese between slices.',
            'Cook until golden on each side.',
          ],
          prepTimeMinutes: 10,
          difficulty: 1,
          category: 'main',
          isVegetarian: true,
        ),
        Recipe(
          id: 'r004',
          title: 'Simple Fruit Salad',
          description: 'A refreshing mix of seasonal fruits.',
          ingredients: ['apple', 'banana', 'orange', 'lemon', 'sugar'],
          steps: [
            'Cut fruits into pieces.',
            'Add lemon juice and sugar.',
            'Toss and serve chilled.',
          ],
          prepTimeMinutes: 15,
          difficulty: 1,
          category: 'dessert',
          isVegetarian: true,
        ),
      ];
}
