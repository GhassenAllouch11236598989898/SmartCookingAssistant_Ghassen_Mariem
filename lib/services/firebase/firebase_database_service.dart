import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../models/history_item.dart';
import '../../models/recipe.dart';

class FirebaseDatabaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseDatabase _database = FirebaseDatabase.instance;

  String? get uid => _auth.currentUser?.uid;

  DatabaseReference? get userRef {
    final userId = uid;
    if (userId == null) return null;
    return _database.ref('users/$userId');
  }

  Future<void> saveThemeMode(String mode) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('settings/themeMode').set(mode);
  }

  Future<String?> getThemeMode() async {
    final ref = userRef;
    if (ref == null) return null;

    final snapshot = await ref.child('settings/themeMode').get();
    return snapshot.value?.toString();
  }

  Future<void> saveLanguage(String languageCode) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('settings/language').set(languageCode);
  }

  Future<void> saveSettings({
    required bool soundEnabled,
    required bool vibrationEnabled,
    required bool notificationsEnabled,
  }) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('settings').update({
      'soundEnabled': soundEnabled,
      'vibrationEnabled': vibrationEnabled,
      'notificationsEnabled': notificationsEnabled,
    });
  }

  Future<void> addHistoryItem(HistoryItem item) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('history/${item.id}').set(item.toJson());
  }

  Future<void> removeHistoryItem(String id) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('history/$id').remove();
  }

  Future<void> clearHistory() async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('history').remove();
  }

  Future<void> saveFavoriteRecipe(Recipe recipe) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('favorites/${recipe.id}').set(recipe.toJson());
  }

  Future<void> removeFavoriteRecipe(String recipeId) async {
    final ref = userRef;
    if (ref == null) return;

    await ref.child('favorites/$recipeId').remove();
  }
}