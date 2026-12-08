import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class HistoryDatabase {
  static final HistoryDatabase instance = HistoryDatabase._init();

  Database? _database;
  final String? _customPath;

  HistoryDatabase._init() : _customPath = null;

  HistoryDatabase.forTesting(String path) : _customPath = path;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = _customPath ??
        join(await getDatabasesPath(), 'memorama_history.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE game_history (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            category TEXT NOT NULL,
            difficulty TEXT NOT NULL,
            moves INTEGER NOT NULL,
            playedAt TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }
}