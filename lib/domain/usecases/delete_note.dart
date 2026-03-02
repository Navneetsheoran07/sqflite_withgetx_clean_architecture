

import 'package:sqflite_withgetx_clean_architecture/domain/repositories/note_repository.dart';

class DeleteNote {
  final NoteRepository repository;
  DeleteNote(this.repository);
  Future<void> call(int id) async {
    await repository.deleteNote(id);
  }
}