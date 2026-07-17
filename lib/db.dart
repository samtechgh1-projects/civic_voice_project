import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DBProvider {
  DBProvider._();
  static final DBProvider instance = DBProvider._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB('civicvoice.db');
    return _db!;
  }

  Future<Database> _initDB(String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, fileName);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE reports(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT,
        location TEXT,
        description TEXT,
        severity TEXT,
        status TEXT,
        photo TEXT,
        created_at TEXT
      )
    ''');
  }

  Future<int> insertReport(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('reports', row);
  }

  Future<Map<String, dynamic>?> getLatestReport() async {
    final db = await database;
    final List<Map<String, Object?>> rows = await db.query(
      'reports',
      orderBy: 'id DESC',
      limit: 1,
    );

    if (rows.isEmpty) {
      return null;
    }

    return rows.first;
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
