import 'package:get/get.dart';
import '../../data/datasources/note_local_datasource.dart';
import '../../data/repositories/note_repository_impl.dart';
import '../../domain/repositories/note_repository.dart';
import '../../domain/usecases/add_note.dart';
import '../../domain/usecases/get_notes.dart';
import '../../domain/usecases/delete_note.dart';
import '../controller/note_controller.dart';

class NoteBinding extends Bindings {
  @override
  void dependencies() {

    // DataSource
    Get.lazyPut<NoteLocalDatasource>(() => NoteLocalDatasource());

    // Repository (REGISTER AS ABSTRACT TYPE)
    Get.lazyPut<NoteRepository>(
          () => NoteRepositoryImpl(Get.find<NoteLocalDatasource>()),
    );

    // UseCases
    Get.lazyPut(() => AddNote(Get.find<NoteRepository>()));
    Get.lazyPut(() => GetNotes(Get.find<NoteRepository>()));
    Get.lazyPut(() => DeleteNote(Get.find<NoteRepository>()));

    // Controller
    Get.lazyPut<NoteController>(
          () => NoteController(
        addNoteUseCase: Get.find<AddNote>(),
        getNotesUseCase: Get.find<GetNotes>(),
        deleteNoteUseCase: Get.find<DeleteNote>(),
      ),
    );
  }
}