import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/user_model.dart';

class DatabaseService {
  DatabaseService._privateConstructor();

  static final DatabaseService instance = DatabaseService._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    final path = join(databasePath, "weather_app.db");

    return await openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');
  }

  // ===========================
  // Insert New User
  // ===========================
  Future<int> insertUser(UserModel user) async {
    final db = await database;

    return await db.insert(
      "users",
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // ===========================
  // Check Email Exists
  // ===========================
  Future<bool> emailExists(String email) async {
    final db = await database;

    final result = await db.query(
      "users",
      where: "email = ?",
      whereArgs: [email],
    );

    return result.isNotEmpty;
  }

  // ===========================
  // Login User
  // ===========================
  Future<UserModel?> loginUser(String email, String password) async {
    final db = await database;

    final result = await db.query(
      "users",
      where: "email = ? AND password = ?",
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return UserModel.fromMap(result.first);
    }

    return null;
  }

  // ===========================
  // Get All Users
  // ===========================
  Future<List<UserModel>> getUsers() async {
    final db = await database;

    final result = await db.query("users");

    return result.map((e) => UserModel.fromMap(e)).toList();
  }

  // ===========================
  // Delete User
  // ===========================
  Future<int> deleteUser(int id) async {
    final db = await database;

    return await db.delete("users", where: "id = ?", whereArgs: [id]);
  }

  // ===========================
  // Close Database
  // ===========================
  Future<void> closeDatabase() async {
    final db = await database;
    db.close();
  }
}
