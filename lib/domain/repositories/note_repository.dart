

import 'package:sqflite_withgetx_clean_architecture/domain/entities/note.dart';

abstract class NoteRepository {
  Future<void>addNote(Note note);
  Future<List<Note>> getNotes();
  Future<void> deleteNote(int id);
}