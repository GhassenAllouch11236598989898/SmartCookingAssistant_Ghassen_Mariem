import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/scan_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/feedback/sound_service.dart';
import '../../services/feedback/vibration_service.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/scan/detected_label_chip.dart';

/// Screen for scanning ingredients using Image Labeling.
class IngredientScanScreen extends StatefulWidget {
  const IngredientScanScreen({super.key});

  @override
  State<IngredientScanScreen> createState() => _IngredientScanScreenState();
}

class _IngredientScanScreenState extends State<IngredientScanScreen> {
  final SoundService _soundService = SoundService();
  final VibrationService _vibrationService = VibrationService();
  final Set<int> _selectedIndices = {};

  @override
  void dispose() {
    _soundService.dispose();
    super.dispose();
  }

  Future<void> _pickAndScan(ImageSource source) async {
    final scanProvider = Provider.of<ScanProvider>(context, listen: false);
    final image = await scanProvider.pickImage(source: source);
    if (image != null) {
      await scanProvider.scanIngredients();
      if (mounted) {
        final settings =
            Provider.of<SettingsProvider>(context, listen: false);
        if (settings.soundEnabled) _soundService.playSuccess();
        if (settings.vibrationEnabled) _vibrationService.vibrateSuccess();
        // Select all by default
        setState(() {
          _selectedIndices.clear();
          for (int i = 0;
              i < scanProvider.detectedIngredients.length;
              i++) {
            _selectedIndices.add(i);
          }
        });
      }
    }
  }

  void _addManualIngredient() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Ingredient'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter ingredient name',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                Provider.of<ScanProvider>(context, listen: false)
                    .addIngredient(controller.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.scanIngredients)),
      body: Consumer<ScanProvider>(
        builder: (context, scanProvider, _) {
          return SingleChildScrollView(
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
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    height: 220,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: AppColors.primary.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt,
                            size: 48,
                            color: AppColors.primary.withOpacity(0.5)),
                        const SizedBox(height: 8),
                        Text('Select an image to scan',
                            style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),

                // Image source buttons
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: AppStrings.takePhoto,
                        icon: Icons.camera_alt,
                        onPressed: () => _pickAndScan(ImageSource.camera),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        text: AppStrings.chooseFromGallery,
                        icon: Icons.photo_library,
                        isOutline: true,
                        onPressed: () => _pickAndScan(ImageSource.gallery),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Loading state
                if (scanProvider.isLoading)
                  const LoadingWidget(message: AppStrings.scanning),

                // Error
                if (scanProvider.errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error, color: AppColors.error),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(scanProvider.errorMessage!,
                                style: const TextStyle(
                                    color: AppColors.error))),
                      ],
                    ),
                  ),

                // Detected ingredients
                if (scanProvider.detectedIngredients.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.detectedIngredients,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      TextButton.icon(
                        onPressed: _addManualIngredient,
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text(AppStrings.addManually),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: scanProvider.detectedIngredients
                        .asMap()
                        .entries
                        .map((entry) {
                      return DetectedLabelChip(
                        label: entry.value.name,
                        confidence: entry.value.confidence,
                        isSelected: _selectedIndices.contains(entry.key),
                        onTap: () {
                          setState(() {
                            if (_selectedIndices.contains(entry.key)) {
                              _selectedIndices.remove(entry.key);
                            } else {
                              _selectedIndices.add(entry.key);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  CustomButton(
                    text: AppStrings.findRecipes,
                    icon: Icons.restaurant,
                    onPressed: () => Navigator.pushNamed(
                        context, AppRoutes.results),
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    text: 'View Full Results',
                    icon: Icons.visibility,
                    isOutline: true,
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.results),
                  ),
                ],

                // Empty state after scan
                if (!scanProvider.isLoading &&
                    scanProvider.selectedImage != null &&
                    scanProvider.detectedIngredients.isEmpty &&
                    scanProvider.errorMessage == null)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(Icons.search_off,
                              size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 8),
                          const Text(AppStrings.noIngredientsDetected),
                          const SizedBox(height: 12),
                          TextButton.icon(
                            onPressed: _addManualIngredient,
                            icon: const Icon(Icons.add),
                            label: const Text(AppStrings.addManually),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
