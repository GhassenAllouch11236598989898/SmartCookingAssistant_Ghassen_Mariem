import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../widgets/common/app_card.dart';

/// About screen with project info and ML Kit API descriptions.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.about)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App logo and name
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.restaurant_menu,
                        size: 48, color: AppColors.primary),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppStrings.appName,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text('Version 1.0.0',
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // About description
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionHeader(
                      icon: Icons.info_outline, title: 'About the App'),
                  const SizedBox(height: 8),
                  Text(AppStrings.aboutDescription,
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Academic context
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionHeader(
                      icon: Icons.school, title: 'Academic Project'),
                  const SizedBox(height: 8),
                  Text(
                    'This app is developed as an academic mini-project (TP) to demonstrate the integration of ML Kit services in a Flutter mobile application.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ML Kit APIs
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionHeader(
                      icon: Icons.psychology, title: 'ML Kit APIs Used'),
                  const SizedBox(height: 12),
                  _ApiInfoTile(
                    icon: Icons.image_search,
                    title: 'Image Labeling',
                    description:
                        'Detects and labels objects in images. Used to identify food ingredients from camera photos.',
                    color: AppColors.primary,
                  ),
                  const Divider(height: 16),
                  _ApiInfoTile(
                    icon: Icons.text_fields,
                    title: 'Text Recognition (OCR)',
                    description:
                        'Extracts text from images. Used to scan recipe notes, food labels, and ingredient lists.',
                    color: AppColors.secondary,
                  ),
                  const Divider(height: 16),
                  _ApiInfoTile(
                    icon: Icons.language,
                    title: 'Language Identification',
                    description:
                        'Identifies the language of recognized text automatically.',
                    color: AppColors.info,
                  ),
                  const Divider(height: 16),
                  _ApiInfoTile(
                    icon: Icons.translate,
                    title: 'On-Device Translation',
                    description:
                        'Translates text between French, English, and Arabic on-device.',
                    color: AppColors.accent,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Built with
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionHeader(
                      icon: Icons.build, title: 'Built With'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _TechChip(label: 'Flutter', color: Colors.blue),
                      _TechChip(label: 'Dart', color: Colors.blueGrey),
                      _TechChip(
                          label: 'Google ML Kit', color: AppColors.primary),
                      _TechChip(label: 'Provider', color: Colors.purple),
                      _TechChip(
                          label: 'SharedPreferences', color: Colors.teal),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(width: 8),
        Text(title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _ApiInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  const _ApiInfoTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(description,
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  final Color color;
  const _TechChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label, style: TextStyle(color: color, fontSize: 12)),
      backgroundColor: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
