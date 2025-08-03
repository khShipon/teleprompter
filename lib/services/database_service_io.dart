import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/script.dart';
import '../models/video.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'prompter_pal.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE scripts(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        createdAt INTEGER NOT NULL,
        updatedAt INTEGER NOT NULL,
        category TEXT DEFAULT 'default',
        isSynced INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE videos(
        id TEXT PRIMARY KEY,
        filename TEXT NOT NULL,
        filePath TEXT NOT NULL,
        duration INTEGER NOT NULL,
        recordedAt INTEGER NOT NULL,
        fileSize INTEGER NOT NULL
      )
    ''');
  }

  // Script operations
  Future<List<Script>> getAllScripts() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scripts',
      orderBy: 'updatedAt DESC',
    );

    return List.generate(maps.length, (i) {
      return Script.fromMap(maps[i]);
    });
  }

  Future<Script?> getScript(String id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scripts',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Script.fromMap(maps.first);
    }
    return null;
  }

  Future<void> insertScript(Script script) async {
    final db = await database;
    await db.insert(
      'scripts',
      script.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateScript(Script script) async {
    final db = await database;
    await db.update(
      'scripts',
      script.toMap(),
      where: 'id = ?',
      whereArgs: [script.id],
    );
  }

  Future<void> deleteScript(String id) async {
    final db = await database;
    await db.delete(
      'scripts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Script>> searchScripts(String query) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'scripts',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'updatedAt DESC',
    );

    return List.generate(maps.length, (i) {
      return Script.fromMap(maps[i]);
    });
  }

  // Video operations
  Future<List<VideoModel>> getAllVideos() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'videos',
      orderBy: 'recordedAt DESC',
    );

    return List.generate(maps.length, (i) {
      return VideoModel.fromMap(maps[i]);
    });
  }

  Future<void> insertVideo(VideoModel video) async {
    final db = await database;
    await db.insert(
      'videos',
      video.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteVideo(String id) async {
    final db = await database;
    await db.delete(
      'videos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
