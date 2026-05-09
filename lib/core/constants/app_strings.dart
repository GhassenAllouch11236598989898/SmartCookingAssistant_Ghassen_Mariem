/// Application string constants.
/// For full localization, use the ARB files in l10n/.
class AppStrings {
  AppStrings._();

  static const String appName = 'Smart Cooking Assistant';
  static const String appSlogan = 'Scan ingredients, cook smarter!';

  // Home screen
  static const String homeTitle = 'Welcome, Chef!';
  static const String homeSubtitle = 'What would you like to do today?';

  // Feature labels
  static const String scanIngredients = 'Scan Ingredients';
  static const String scanText = 'Scan Text (OCR)';
  static const String recipeSuggestions = 'Recipe Suggestions';
  static const String history = 'History';
  static const String favorites = 'Favorites';
  static const String settings = 'Settings';
  static const String about = 'About';

  // Scan
  static const String takePhoto = 'Take Photo';
  static const String chooseFromGallery = 'Choose from Gallery';
  static const String scanning = 'Scanning...';
  static const String noIngredientsDetected = 'No ingredients detected';
  static const String detectedIngredients = 'Detected Ingredients';
  static const String detectedText = 'Detected Text';
  static const String confidence = 'Confidence';

  // Recipes
  static const String noRecipesFound = 'No recipes found';
  static const String matchPercentage = 'Match';
  static const String prepTime = 'Prep Time';
  static const String difficulty = 'Difficulty';
  static const String ingredients = 'Ingredients';
  static const String steps = 'Steps';
  static const String missingIngredients = 'Missing Ingredients';

  // History
  static const String noHistory = 'No history yet';
  static const String clearHistory = 'Clear History';

  // Settings
  static const String darkMode = 'Dark Mode';
  static const String lightMode = 'Light Mode';
  static const String systemMode = 'System Mode';
  static const String language = 'Language';
  static const String soundEffects = 'Sound Effects';
  static const String vibration = 'Vibration';
  static const String notifications = 'Notifications';

  // About
  static const String aboutDescription =
      'Smart Cooking Assistant is an intelligent mobile app that helps you scan ingredients from your fridge or pantry, extract text from food labels and recipe notes, and discover new recipes based on what you have.';
  static const String mlKitInfo =
      'This app uses Google ML Kit for on-device machine learning, including Image Labeling and Text Recognition (OCR).';
  static const String builtWith = 'Built with Flutter & Dart';

  // Notifications
  static const String notificationTitle = 'Smart Cooking Assistant';
  static const String notificationBody =
      'Scan your fridge and discover a new recipe today!';

  // Actions
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String translate = 'Translate';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String retry = 'Retry';
  static const String continueText = 'Continue';
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';
  static const String findRecipes = 'Find Recipes';
  static const String saveToFavorites = 'Save to Favorites';
  static const String addManually = 'Add Manually';
}
