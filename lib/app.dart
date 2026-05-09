import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/constants/app_routes.dart';
import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'providers/theme_provider.dart';
import 'providers/language_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/auth/auth_gate.dart';
import 'screens/auth/login_register_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/about/about_screen.dart';
import 'screens/scan/ingredient_scan_screen.dart';
import 'screens/scan/ocr_scan_screen.dart';
import 'screens/scan/results_screen.dart';
import 'screens/recipes/recipe_suggestions_screen.dart';
import 'screens/recipes/recipe_detail_screen.dart';
import 'screens/recipes/favorites_screen.dart';
import 'screens/history/history_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'screens/custom_recipes/custom_recipes_screen.dart';

/// Root widget of the Smart Cooking Assistant app.
class SmartCookingApp extends StatelessWidget {
  const SmartCookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,

      // Theme configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      // Localization configuration
      locale: languageProvider.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('fr'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Routes
      initialRoute: AppRoutes.authGate,
      routes: {
        AppRoutes.authGate: (_) => const AuthGate(),
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginRegisterScreen(),
        AppRoutes.onboarding: (_) => const OnboardingScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.about: (_) => const AboutScreen(),
        AppRoutes.ingredientScan: (_) => const IngredientScanScreen(),
        AppRoutes.ocrScan: (_) => const OcrScanScreen(),
        AppRoutes.results: (_) => const ResultsScreen(),
        AppRoutes.recipeSuggestions: (_) => const RecipeSuggestionsScreen(),
        AppRoutes.recipeDetail: (_) => const RecipeDetailScreen(),
        AppRoutes.favorites: (_) => const FavoritesScreen(),
        AppRoutes.history: (_) => const HistoryScreen(),
        AppRoutes.settings: (_) => const SettingsScreen(),
        AppRoutes.customRecipes: (_) => const CustomRecipesScreen(),
      },
    );
  }
}
