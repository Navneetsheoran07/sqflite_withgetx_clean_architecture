

import 'package:sqflite_withgetx_clean_architecture/core/database_helper.dart';
import 'package:sqflite_withgetx_clean_architecture/data/models/note_model.dart';

class NoteLocalDatasource {
  final dbHelper=DatabaseHelper();


  Future<void>addNote(NoteModel note)async{
    final db = await dbHelper.database;
    await db.insert('notes', note.toMap());

  }
  Future<List<NoteModel>>getNotes()async{
    final db = await dbHelper.database;
    final result = await db.query('notes');
    return result.map((e)=>
        NoteModel.fromMap(e)).toList();
  }

  Future<void> deleteNote(int id)async{
    final db = await dbHelper.database;
    await db.delete('notes',where: 'id=?',whereArgs: [id]);
  }

}