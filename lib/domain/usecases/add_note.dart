

import 'package:sqflite_withgetx_clean_architecture/domain/entities/note.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/repositories/note_repository.dart';

class AddNote {
  final NoteRepository repository;
  AddNote(this.repository);

  Future<void>call(Note note)async{
    await repository.addNote(note);
  }
}