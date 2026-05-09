import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/history_item.dart';
import '../services/firebase/firebase_database_service.dart';

/// Provider for managing scan and recipe history.
class HistoryProvider extends ChangeNotifier {
  final SharedPreferences _prefs;
  static const String _key = 'history_items';
  final FirebaseDatabaseService _firebaseDb = FirebaseDatabaseService();

  List<HistoryItem> _items = [];

  HistoryProvider(this._prefs) {
    _loadHistory();
  }

  List<HistoryItem> get items => List.unmodifiable(_items);

  /// Get items filtered by type.
  List<HistoryItem> getItemsByType(String type) {
    return _items.where((item) => item.type == type).toList();
  }

  /// Search history items.
  List<HistoryItem> search(String query) {
    final q = query.toLowerCase();
    return _items
        .where((item) =>
            item.title.toLowerCase().contains(q) ||
            item.summary.toLowerCase().contains(q))
        .toList();
  }

  void _loadHistory() {
    final jsonString = _prefs.getString(_key);
    if (jsonString != null) {
      final List<dynamic> decoded = jsonDecode(jsonString);
      _items = decoded
          .map((e) => HistoryItem.fromJson(e as Map<String, dynamic>))
          .toList();
      // Sort by timestamp (newest first)
      _items.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    }
  }

  Future<void> _saveHistory() async {
    final jsonString = jsonEncode(_items.map((e) => e.toJson()).toList());
    await _prefs.setString(_key, jsonString);
  }

  bool get _isLoggedIn {
    try {
      return FirebaseAuth.instance.currentUser != null;
    } catch (_) {
      return false; // Firebase not available on this platform
    }
  }

  /// Add an item to history.
  Future<void> addItem(HistoryItem item) async {
    _items.insert(0, item);
    await _saveHistory();
    if (_isLoggedIn) {
      await _firebaseDb.addHistoryItem(item);
    }
    notifyListeners();
  }

  /// Remove an item from history.
  Future<void> removeItem(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _saveHistory();
    if (_isLoggedIn) {
      await _firebaseDb.removeHistoryItem(id);
    }
    notifyListeners();
  }

  /// Clear all history.
  Future<void> clearHistory() async {
    _items.clear();
    await _prefs.remove(_key);
    if (_isLoggedIn) {
      await _firebaseDb.clearHistory();
    }
    notifyListeners();
  }
}
