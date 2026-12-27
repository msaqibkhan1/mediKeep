import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  //initialize Database
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, fileName);

    Future<void> createDB(Database db, int version) async {
      await db.execute('''
        CREATE TABLE medicines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        strength TEXT,
        form TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        expiryDate TEXT NOT NULL,
        notes TEXT,
        createdAt TEXT NOT NULL
        )
        ''');

      // API Medicine Catalog Table
      await db.execute('''
      CREATE TABLE medicine_catalog (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        medicineName TEXT NOT NULL,
        genericName TEXT,
        dosageForm TEXT,
        indication TEXT,
        createdAt TEXT NOT NULL
      )
    ''');
    }

    return await openDatabase(path, version: 1, onCreate: createDB);
  }

  //Database getter
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('medikeep.db');

    return _database!;
  }
}
