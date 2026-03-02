

import 'package:sqflite_withgetx_clean_architecture/domain/entities/note.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/repositories/note_repository.dart';

class GetNotes {
  final NoteRepository repository;
  GetNotes(this.repository);
  Future<List<Note>> call() async {
    return await repository.getNotes();
  }
}