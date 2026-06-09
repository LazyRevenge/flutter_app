import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'health_tracker.db');
    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        full_name TEXT NOT NULL,
        birth_date TEXT NOT NULL,
        phone TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE policies (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        type TEXT NOT NULL,
        number TEXT NOT NULL,
        valid_until TEXT,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE medical_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        visit_date TEXT NOT NULL,
        doctor TEXT,
        specialty TEXT NOT NULL,
        clinic TEXT,
        notes TEXT,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE vaccinations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        vaccine_name TEXT NOT NULL,
        vaccination_date TEXT NOT NULL,
        doctor TEXT,
        clinic_address TEXT,
        batch_number TEXT,
        next_date TEXT,
        is_completed INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE chronic_diseases (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        disease_name TEXT NOT NULL,
        icd_code TEXT,
        diagnosed_at TEXT,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE examinations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        disease_id INTEGER NOT NULL,
        exam_name TEXT NOT NULL,
        interval_days INTEGER,
        last_done_at TEXT,
        is_done INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (disease_id) REFERENCES chronic_diseases(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE reminders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        event_type TEXT NOT NULL,
        title TEXT NOT NULL,
        remind_at TEXT NOT NULL,
        is_completed INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');

    await _seedDemoUsers(db);
  }

  Future<void> _seedDemoUsers(Database db) async {
    final users = [
      {'full_name': 'Мария', 'birth_date': '1990-03-15', 'phone': null},
      {'full_name': 'Ирина', 'birth_date': '1985-07-22', 'phone': null},
      {'full_name': 'Никита', 'birth_date': '2015-11-08', 'phone': null},
      {'full_name': 'Тимофей', 'birth_date': '2018-04-30', 'phone': null},
      {'full_name': 'Авдотья', 'birth_date': '1945-12-01', 'phone': null},
    ];

    for (final user in users) {
      await db.insert('users', user);
    }
  }
}
