import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Singleton wrapper around the sqflite database.
/// Two tables:
///   streak  — single-row snapshot of gamification state
///   expense — log of automatically captured SMS expenses
class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'savestreak.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE streak (
            id INTEGER PRIMARY KEY,
            current_streak INTEGER NOT NULL,
            longest_streak INTEGER NOT NULL,
            total_saved INTEGER NOT NULL,
            total_amount REAL NOT NULL,
            xp INTEGER NOT NULL,
            last_saved_date TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE expense (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            amount REAL NOT NULL,
            sender TEXT,
            body TEXT,
            created_at TEXT NOT NULL
          )
        ''');
        // Seed the single streak row
        await db.insert('streak', {
          'id': 1,
          'current_streak': 0,
          'longest_streak': 0,
          'total_saved': 0,
          'total_amount': 0.0,
          'xp': 0,
          'last_saved_date': null,
        });
      },
    );
  }
}
