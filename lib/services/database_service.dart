import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'publications.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  static Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE publications(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        duration INTEGER NOT NULL,
        status TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        category TEXT NOT NULL,
        likes INTEGER DEFAULT 0,
        comments INTEGER DEFAULT 0,
        amount TEXT,
        deadline TEXT,
        company TEXT,
        location TEXT,
        salary TEXT
      )
    ''');
  }

  // Insérer une nouvelle publication
  static Future<int> insertPublication(Map<String, dynamic> publication) async {
    final db = await database;
    return await db.insert('publications', publication);
  }

  // Récupérer toutes les publications d'une catégorie
  static Future<List<Map<String, dynamic>>> getPublicationsByCategory(String category) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'publications',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'createdAt DESC',
    );
    return maps;
  }

  // Récupérer toutes les publications
  static Future<List<Map<String, dynamic>>> getAllPublications() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'publications',
      orderBy: 'createdAt DESC',
    );
    return maps;
  }

  // Mettre à jour une publication
  static Future<int> updatePublication(Map<String, dynamic> publication) async {
    final db = await database;
    return await db.update(
      'publications',
      publication,
      where: 'id = ?',
      whereArgs: [publication['id']],
    );
  }

  // Supprimer une publication
  static Future<int> deletePublication(int id) async {
    final db = await database;
    return await db.delete(
      'publications',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Compter les publications par catégorie
  static Future<int> getPublicationCountByCategory(String category) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM publications WHERE category = ?',
      [category],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // Compter les publications publiées par catégorie
  static Future<int> getPublishedCountByCategory(String category) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM publications WHERE category = ? AND status = ?',
      [category, 'Publié'],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // Fermer la base de données
  static Future<void> closeDatabase() async {
    final db = await database;
    await db.close();
  }
} 