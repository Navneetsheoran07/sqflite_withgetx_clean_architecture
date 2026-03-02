


import 'package:sqflite_withgetx_clean_architecture/data/datasources/note_local_datasource.dart';
import 'package:sqflite_withgetx_clean_architecture/data/models/note_model.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/entities/note.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository{
  final NoteLocalDatasource localDatasource;
  NoteRepositoryImpl(this.localDatasource);



  @override
  Future<void> addNote(Note note)async {
   final model= NoteModel(
       title: note.title,
     content: note.content,
   );
   await localDatasource.addNote(model);

  }

  @override
  Future<void> deleteNote(int id)async {
   await localDatasource.deleteNote(id);
  }

  @override
  Future<List<Note>> getNotes() async{

    return await localDatasource.getNotes();
  }
  
}