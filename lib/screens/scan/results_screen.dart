import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../models/history_item.dart';
import '../../providers/scan_provider.dart';
import '../../providers/history_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/scan/detected_label_chip.dart';

/// Screen showing results from image labeling or OCR scan.
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scanProvider = Provider.of<ScanProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Results')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image preview
            if (scanProvider.selectedImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(
                  scanProvider.selectedImage!,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 20),

            // Detected ingredients section
            if (scanProvider.detectedIngredients.isNotEmpty) ...[
              _buildSectionHeader(context, Icons.label,
                  AppStrings.detectedIngredients),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        scanProvider.detectedIngredients.map((ingredient) {
                      return DetectedLabelChip(
                        label: ingredient.name,
                        confidence: ingredient.confidence,
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${scanProvider.detectedIngredients.length} items detected',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],

            // OCR text section
            if (scanProvider.ocrText.isNotEmpty) ...[
              const SizedBox(height: 20),
              _buildSectionHeader(
                  context, Icons.text_snippet, AppStrings.detectedText),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(
                    scanProvider.ocrText,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),

            // Action buttons
            CustomButton(
              text: AppStrings.findRecipes,
              icon: Icons.restaurant,
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.recipeSuggestions),
            ),
            const SizedBox(height: 12),
            CustomButton(
              text: 'Save to History',
              icon: Icons.save,
              isOutline: true,
              onPressed: () {
                final historyProvider =
                    Provider.of<HistoryProvider>(context, listen: false);
                final summary = scanProvider.detectedIngredients.isNotEmpty
                    ? scanProvider.detectedIngredients
                        .map((e) => e.name)
                        .join(', ')
                    : scanProvider.ocrText.length > 100
                        ? '${scanProvider.ocrText.substring(0, 100)}...'
                        : scanProvider.ocrText;
                historyProvider.addItem(HistoryItem(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: scanProvider.detectedIngredients.isNotEmpty
                      ? 'Ingredient Scan'
                      : 'OCR Scan',
                  type: scanProvider.detectedIngredients.isNotEmpty
                      ? 'scan_ingredients'
                      : 'scan_ocr',
                  summary: summary,
                ));
                Helpers.showSnackBar(context, 'Saved to history!');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
      BuildContext context, IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
