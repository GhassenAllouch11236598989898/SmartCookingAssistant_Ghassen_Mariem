import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../models/history_item.dart';
import '../../providers/scan_provider.dart';
import '../../providers/history_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/feedback/sound_service.dart';
import '../../services/feedback/vibration_service.dart';
import '../../services/ml/translation_service.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/loading_widget.dart';

/// Screen for scanning text using OCR / Text Recognition.
class OcrScanScreen extends StatefulWidget {
  const OcrScanScreen({super.key});

  @override
  State<OcrScanScreen> createState() => _OcrScanScreenState();
}

class _OcrScanScreenState extends State<OcrScanScreen> {
  final SoundService _soundService = SoundService();
  final VibrationService _vibrationService = VibrationService();
  final TranslationService _translationService = TranslationService();
  String _translatedText = '';
  bool _isTranslating = false;
  String _selectedTargetLang = 'fr';

  @override
  void dispose() {
    _soundService.dispose();
    _translationService.dispose();
    super.dispose();
  }

  Future<void> _pickAndScan(ImageSource source) async {
    final scanProvider = Provider.of<ScanProvider>(context, listen: false);
    final image = await scanProvider.pickImage(source: source);
    if (image != null) {
      await scanProvider.scanText();
      if (mounted) {
        final settings =
            Provider.of<SettingsProvider>(context, listen: false);
        if (settings.soundEnabled) _soundService.playSuccess();
        if (settings.vibrationEnabled) _vibrationService.vibrateSuccess();
      }
    }
  }

  Future<void> _translateText(String text) async {
    setState(() => _isTranslating = true);
    try {
      _translatedText = await _translationService.translate(
        text,
        fromLanguage: 'en',
        toLanguage: _selectedTargetLang,
      );
    } catch (e) {
      _translatedText = 'Translation failed';
    }
    setState(() => _isTranslating = false);
  }

  void _saveToHistory(String text) {
    final historyProvider =
        Provider.of<HistoryProvider>(context, listen: false);
    historyProvider.addItem(HistoryItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'OCR Scan',
      type: 'scan_ocr',
      summary: text.length > 100 ? '${text.substring(0, 100)}...' : text,
    ));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Saved to history!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.scanText)),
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
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: AppColors.secondary.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.text_fields,
                            size: 48,
                            color: AppColors.secondary.withOpacity(0.5)),
                        const SizedBox(height: 8),
                        Text('Select an image with text',
                            style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),

                // Source buttons
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: AppStrings.takePhoto,
                        icon: Icons.camera_alt,
                        color: AppColors.secondary,
                        onPressed: () => _pickAndScan(ImageSource.camera),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        text: AppStrings.chooseFromGallery,
                        icon: Icons.photo_library,
                        isOutline: true,
                        color: AppColors.secondary,
                        onPressed: () => _pickAndScan(ImageSource.gallery),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Loading
                if (scanProvider.isLoading)
                  const LoadingWidget(message: 'Recognizing text...'),

                // Error
                if (scanProvider.errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(scanProvider.errorMessage!,
                        style: const TextStyle(color: AppColors.error)),
                  ),

                // OCR results
                if (scanProvider.ocrText.isNotEmpty) ...[
                  Text(
                    AppStrings.detectedText,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: SelectableText(
                      scanProvider.ocrText,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Translation section
                  Row(
                    children: [
                      const Icon(Icons.translate, size: 20),
                      const SizedBox(width: 8),
                      const Text('Translate to: '),
                      DropdownButton<String>(
                        value: _selectedTargetLang,
                        items: const [
                          DropdownMenuItem(
                              value: 'fr', child: Text('Français')),
                          DropdownMenuItem(
                              value: 'en', child: Text('English')),
                          DropdownMenuItem(
                              value: 'ar', child: Text('العربية')),
                        ],
                        onChanged: (value) {
                          setState(() => _selectedTargetLang = value!);
                        },
                      ),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: _isTranslating
                            ? null
                            : () => _translateText(scanProvider.ocrText),
                        child: _isTranslating
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2))
                            : const Text(AppStrings.translate),
                      ),
                    ],
                  ),

                  if (_translatedText.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: AppColors.info.withOpacity(0.3)),
                      ),
                      child: SelectableText(
                        _translatedText,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'Save to History',
                          icon: Icons.save,
                          isOutline: true,
                          onPressed: () =>
                              _saveToHistory(scanProvider.ocrText),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          text: 'View Results',
                          icon: Icons.visibility,
                          onPressed: () => Navigator.pushNamed(
                              context, AppRoutes.results),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
