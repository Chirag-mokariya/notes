import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._privetConstructor();

  static final DBHelper instance = DBHelper._privetConstructor();
  static Database? _database;

  //database and columns
  static final String dbName = "my_app.db";
  static final int dbVersion = 1;
  static final String tableName = "notes";
  static final String colId = "id";
  static final String colName = "name";
  static final String colDescription = "description";

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    return openDatabase(
      join(await getDatabasesPath(), dbName),
      version: dbVersion,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE $tableName(
            $colId INTEGER PRIMARY KEY AUTOINCREMENT,
            $colName TEXT NOT NULL,
            $colDescription TEXT
          )
        ''');
      },
    );
  }

  //insert
  Future<int> insertNote(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert(tableName, row);
  }

  //fetch all
  Future<List<Map<String, dynamic>>> fetchAllNotes() async {
    Database db = await instance.database;
    return await db.query(tableName);
  }

  // update
  Future<int> updateNote(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.update(
      tableName,
      row,
      where: "$colId=?",
      whereArgs: [row['id']],
    );
  }

  //delete
  Future<int> deleteNote(int id) async {
    Database db = await instance.database;
    return await db.delete(tableName, where: "$colId=?", whereArgs: [id]);
  }
}
