import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/custom_recipe.dart';
import '../../services/sqlite/custom_recipe_service.dart';

/// Screen for adding or editing a custom recipe (SQLite CRUD - CREATE / UPDATE).
/// If [recipe] is provided, the screen works in edit mode. Otherwise, add mode.
class AddEditCustomRecipeScreen extends StatefulWidget {
  final CustomRecipe? recipe;

  const AddEditCustomRecipeScreen({super.key, this.recipe});

  @override
  State<AddEditCustomRecipeScreen> createState() =>
      _AddEditCustomRecipeScreenState();
}

class _AddEditCustomRecipeScreenState extends State<AddEditCustomRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _service = CustomRecipeService();

  String _selectedCategory = 'main';
  bool _isSaving = false;

  /// Whether we are editing an existing recipe.
  bool get _isEditing => widget.recipe != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      // Pre-fill fields with existing recipe data for UPDATE
      _titleController.text = widget.recipe!.title;
      _ingredientsController.text = widget.recipe!.ingredients;
      _instructionsController.text = widget.recipe!.instructions;
      _selectedCategory = widget.recipe!.category;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ingredientsController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  /// Save the recipe (CREATE or UPDATE) to SQLite.
  Future<void> _saveRecipe() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      if (_isEditing) {
        // UPDATE - Edit existing recipe in SQLite
        final updated = widget.recipe!.copyWith(
          title: _titleController.text.trim(),
          ingredients: _ingredientsController.text.trim(),
          instructions: _instructionsController.text.trim(),
          category: _selectedCategory,
        );
        await _service.editRecipe(updated);
      } else {
        // CREATE - Add new recipe to SQLite
        await _service.addRecipe(
          title: _titleController.text.trim(),
          ingredients: _ingredientsController.text.trim(),
          instructions: _instructionsController.text.trim(),
          category: _selectedCategory,
        );
      }

      if (mounted) {
        Navigator.pop(context, true); // Return true to signal refresh
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving recipe: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Recipe' : 'Add Recipe'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title field
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Recipe Title',
                  prefixIcon: Icon(Icons.restaurant_menu),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a recipe title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Ingredients field
              TextFormField(
                controller: _ingredientsController,
                decoration: const InputDecoration(
                  labelText: 'Ingredients',
                  prefixIcon: Icon(Icons.kitchen),
                  hintText: 'e.g. 2 eggs, 1 cup flour, salt',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the ingredients';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Instructions field
              TextFormField(
                controller: _instructionsController,
                decoration: const InputDecoration(
                  labelText: 'Instructions',
                  prefixIcon: Icon(Icons.receipt_long),
                  hintText: 'Step-by-step cooking instructions',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the instructions';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Category selector
              const Text(
                'Category',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _CategoryChip(
                    label: '🍽️ Main',
                    value: 'main',
                    selected: _selectedCategory == 'main',
                    onSelected: () => setState(() => _selectedCategory = 'main'),
                  ),
                  _CategoryChip(
                    label: '🍰 Dessert',
                    value: 'dessert',
                    selected: _selectedCategory == 'dessert',
                    onSelected: () =>
                        setState(() => _selectedCategory = 'dessert'),
                  ),
                  _CategoryChip(
                    label: '🥗 Salad',
                    value: 'salad',
                    selected: _selectedCategory == 'salad',
                    onSelected: () =>
                        setState(() => _selectedCategory = 'salad'),
                  ),
                  _CategoryChip(
                    label: '🍳 Breakfast',
                    value: 'breakfast',
                    selected: _selectedCategory == 'breakfast',
                    onSelected: () =>
                        setState(() => _selectedCategory = 'breakfast'),
                  ),
                  _CategoryChip(
                    label: '🍿 Snack',
                    value: 'snack',
                    selected: _selectedCategory == 'snack',
                    onSelected: () =>
                        setState(() => _selectedCategory = 'snack'),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Save button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveRecipe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          _isEditing ? 'Update Recipe' : 'Save Recipe',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Category selection chip widget.
class _CategoryChip extends StatelessWidget {
  final String label;
  final String value;
  final bool selected;
  final VoidCallback onSelected;

  const _CategoryChip({
    required this.label,
    required this.value,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: AppColors.primary.withValues(alpha: 0.2),
    );
  }
}
