import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Chip widget for displaying an ingredient.
class IngredientChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isMissing;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const IngredientChip({
    super.key,
    required this.label,
    this.isSelected = false,
    this.isMissing = false,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        label: Text(
          label,
          style: TextStyle(
            color: isMissing
                ? AppColors.error
                : isSelected
                    ? Colors.white
                    : AppColors.textPrimaryLight,
            fontSize: 13,
          ),
        ),
        backgroundColor: isMissing
            ? AppColors.error.withOpacity(0.1)
            : isSelected
                ? AppColors.primary
                : AppColors.chipBackground,
        deleteIcon: onDelete != null
            ? const Icon(Icons.close, size: 16)
            : null,
        onDeleted: onDelete,
        avatar: isMissing
            ? const Icon(Icons.warning, size: 16, color: AppColors.error)
            : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isMissing
                ? AppColors.error.withOpacity(0.3)
                : isSelected
                    ? AppColors.primary
                    : Colors.transparent,
          ),
        ),
      ),
    );
  }
}
