import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('todoist.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        category_name TEXT NOT NULL,
        title TEXT NOT NULL,
        date TEXT NOT NULL,
        isDone INTEGER NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');
  }

  // --- User Operations ---
  Future<int> registerUser(String name, String email, String password) async {
    final db = await instance.database;
    return await db.insert('users', {
      'name': name,
      'email': email,
      'password': password,
    });
  }

  Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    final db = await instance.database;
    final maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) return maps.first;
    return null;
  }

  // --- Category Operations ---
  Future<int> addCategory(int userId, String name) async {
    final db = await instance.database;
    return await db.insert('categories', {'user_id': userId, 'name': name});
  }

  Future<List<Map<String, dynamic>>> getCategories(int userId) async {
    final db = await instance.database;
    return await db.query('categories', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<int> deleteCategory(int id) async {
    final db = await instance.database;
    return await db.delete('categories', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateCategory(int id, String oldName, String newName) async {
    final db = await instance.database;
    
    await db.update(
      'categories',
      {'name': newName},
      where: 'id = ?',
      whereArgs: [id],
    );

    return await db.update(
      'tasks',
      {'category_name': newName},
      where: 'category_name = ?',
      whereArgs: [oldName],
    );
  }

  // --- Task Operations ---
  Future<int> addTask(int userId, String categoryName, String title, String date) async {
    final db = await instance.database;
    return await db.insert('tasks', {
      'user_id': userId,
      'category_name': categoryName,
      'title': title,
      'date': date,
      'isDone': 0,
    });
  }

  Future<int> updateTask(int id, String categoryName, String title, String date) async {
    final db = await instance.database;
    return await db.update(
      'tasks',
      {
        'category_name': categoryName,
        'title': title,
        'date': date,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Map<String, dynamic>>> getTasks(int userId) async {
    final db = await instance.database;
    return await db.query('tasks', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<int> updateTaskStatus(int id, int isDone) async {
    final db = await instance.database;
    return await db.update('tasks', {'isDone': isDone}, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteTask(int id) async {
    final db = await instance.database;
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
