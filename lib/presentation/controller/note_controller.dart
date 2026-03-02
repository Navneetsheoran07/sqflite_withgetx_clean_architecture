


import 'package:get/get.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/entities/note.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/usecases/add_note.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/usecases/delete_note.dart';
import 'package:sqflite_withgetx_clean_architecture/domain/usecases/get_notes.dart';

class NoteController extends GetxController{
  final AddNote addNoteUseCase;
  final GetNotes getNotesUseCase;
  final DeleteNote deleteNoteUseCase;


  NoteController({
    required this.addNoteUseCase,
    required this.getNotesUseCase,
    required this.deleteNoteUseCase,
  });

  var notes=<Note>[].obs;

  @override
  void onInit() {
    fetchNotes();
    super.onInit();
  }

  void fetchNotes()async {
final result=await getNotesUseCase();
notes.assignAll(result);

  }
  void addNote(String title,String content)async{
    await addNoteUseCase(Note(title: title, content: content));
    fetchNotes();
  }
  void deleteNote(int id) async {
    await deleteNoteUseCase(id);
    fetchNotes();
  }
}