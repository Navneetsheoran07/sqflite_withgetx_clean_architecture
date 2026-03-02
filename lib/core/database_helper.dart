

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  //Static instance
  static final DatabaseHelper _instance=DatabaseHelper._internal();

  //Factory constructor
  factory DatabaseHelper()=>_instance;
  // private constructor
  DatabaseHelper._internal();

  Database? _database;

  Future<Database>get database async{
if (_database!=null) return _database!;
_database=await _initDB();
    return _database!;
  }

  Future<Database>_initDB() async{
    final path=join(await getDatabasesPath(),'notes.db');
    return await openDatabase(path,
    version: 1,
      onCreate: (db,version)async{
      await db.execute('''
      CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT
          )
      ''');
      },


    );
  }

}