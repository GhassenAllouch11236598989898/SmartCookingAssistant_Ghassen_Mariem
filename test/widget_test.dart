import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tp111/app.dart';
import 'package:tp111/providers/theme_provider.dart';
import 'package:tp111/providers/language_provider.dart';
import 'package:tp111/providers/settings_provider.dart';
import 'package:tp111/providers/scan_provider.dart';
import 'package:tp111/providers/recipe_provider.dart';
import 'package:tp111/providers/history_provider.dart';
import 'package:tp111/providers/favorites_provider.dart';

void main() {
  testWidgets('App should render splash screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider(prefs)),
          ChangeNotifierProvider(create: (_) => LanguageProvider(prefs)),
          ChangeNotifierProvider(create: (_) => SettingsProvider(prefs)),
          ChangeNotifierProvider(create: (_) => ScanProvider()),
          ChangeNotifierProvider(create: (_) => RecipeProvider()),
          ChangeNotifierProvider(create: (_) => HistoryProvider(prefs)),
          ChangeNotifierProvider(create: (_) => FavoritesProvider(prefs)),
        ],
        child: const SmartCookingApp(),
      ),
    );

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify that the splash screen is displayed
    expect(find.text('Smart Cooking Assistant'), findsOneWidget);
    expect(find.text('Scan ingredients, cook smarter!'), findsOneWidget);
  });

  testWidgets('App should contain restaurant icon on splash screen',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider(prefs)),
          ChangeNotifierProvider(create: (_) => LanguageProvider(prefs)),
          ChangeNotifierProvider(create: (_) => SettingsProvider(prefs)),
          ChangeNotifierProvider(create: (_) => ScanProvider()),
          ChangeNotifierProvider(create: (_) => RecipeProvider()),
          ChangeNotifierProvider(create: (_) => HistoryProvider(prefs)),
          ChangeNotifierProvider(create: (_) => FavoritesProvider(prefs)),
        ],
        child: const SmartCookingApp(),
      ),
    );

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify that the restaurant icon is displayed
    expect(find.byIcon(Icons.restaurant_menu), findsOneWidget);
  });
}
