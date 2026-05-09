import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';

/// Home screen with feature cards and bottom navigation.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.homeTitle,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.homeSubtitle,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.settings),
                    icon: const Icon(Icons.settings_rounded, size: 28),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Hero banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.auto_awesome, color: Colors.white, size: 32),
                    const SizedBox(height: 12),
                    const Text(
                      'AI-Powered Cooking',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppStrings.appSlogan,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick actions title
              Text(
                'Quick Actions',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Feature grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: [
                  _FeatureCard(
                    icon: Icons.camera_alt_rounded,
                    title: AppStrings.scanIngredients,
                    subtitle: 'Detect food items',
                    color: AppColors.primary,
                    onTap: () => Navigator.pushNamed(
                        context, AppRoutes.ingredientScan),
                  ),
                  _FeatureCard(
                    icon: Icons.text_fields_rounded,
                    title: AppStrings.scanText,
                    subtitle: 'Extract text from labels',
                    color: AppColors.secondary,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.ocrScan),
                  ),
                  _FeatureCard(
                    icon: Icons.restaurant_menu_rounded,
                    title: AppStrings.recipeSuggestions,
                    subtitle: 'Find recipes',
                    color: AppColors.accent,
                    onTap: () => Navigator.pushNamed(
                        context, AppRoutes.recipeSuggestions),
                  ),
                  _FeatureCard(
                    icon: Icons.history_rounded,
                    title: AppStrings.history,
                    subtitle: 'View past scans',
                    color: AppColors.info,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.history),
                  ),
                  _FeatureCard(
                    icon: Icons.favorite_rounded,
                    title: AppStrings.favorites,
                    subtitle: 'Saved recipes',
                    color: Colors.redAccent,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.favorites),
                  ),
                  _FeatureCard(
                    icon: Icons.book_rounded,
                    title: 'My Recipes',
                    subtitle: 'SQLite CRUD',
                    color: AppColors.secondaryDark,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.customRecipes),
                  ),
                  _FeatureCard(
                    icon: Icons.info_outline_rounded,
                    title: AppStrings.about,
                    subtitle: 'About this app',
                    color: Colors.teal,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.about),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Individual feature card widget.
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
