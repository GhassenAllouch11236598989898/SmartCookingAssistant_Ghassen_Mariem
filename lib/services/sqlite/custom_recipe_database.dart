import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import '../../models/custom_recipe.dart';

/// SQLite database helper for the custom_recipes table.
/// Handles database initialization and CRUD operations.
class CustomRecipeDatabase {
  static Database? _database;

  static const String _dbName = 'smart_cooking.db';
  static const int _dbVersion = 1;

  /// Get the database instance, initializing if necessary.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Initialize the SQLite database.
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  /// Create the custom_recipes table when database is first created.
  Future<void> _onCreate(Database db, int version) async {
    await db.execute(CustomRecipe.createTableSql);
  }

  // ==================== CRUD Operations ====================

  /// CREATE - Insert a new custom recipe into the database.
  Future<int> insertRecipe(CustomRecipe recipe) async {
    final db = await database;
    // Remove id so SQLite auto-generates it
    final map = recipe.toJson()..remove('id');
    return db.insert(CustomRecipe.tableName, map);
  }

  /// READ - Get all custom recipes from the database, newest first.
  Future<List<CustomRecipe>> getRecipes() async {
    final db = await database;
    final results = await db.query(
      CustomRecipe.tableName,
      orderBy: 'createdAt DESC',
    );
    return results.map((json) => CustomRecipe.fromJson(json)).toList();
  }

  /// UPDATE - Update an existing custom recipe.
  Future<int> updateRecipe(CustomRecipe recipe) async {
    final db = await database;
    return db.update(
      CustomRecipe.tableName,
      recipe.toJson(),
      where: 'id = ?',
      whereArgs: [recipe.id],
    );
  }

  /// DELETE - Delete a custom recipe by id.
  Future<int> deleteRecipe(int id) async {
    final db = await database;
    return db.delete(
      CustomRecipe.tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// DELETE ALL - Clear all custom recipes from the database.
  Future<void> clearRecipes() async {
    final db = await database;
    await db.delete(CustomRecipe.tableName);
  }
}
