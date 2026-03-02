import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_withgetx_clean_architecture/presentation/controller/note_controller.dart';

class NotePage extends GetView<NoteController> {
  NotePage({super.key});

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes App")),
      body: Column(
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(hintText: "Title"),
          ),
          TextField(
            controller: contentController,
            decoration: const InputDecoration(hintText: "Content"),
          ),
          ElevatedButton(
            onPressed: () {
              controller.addNote(
                titleController.text,
                contentController.text,
              );
            },
            child: const Text("Add Note"),
          ),
          Expanded(
            child: Obx(
                  () => ListView.builder(
                itemCount: controller.notes.length,
                itemBuilder: (context, index) {
                  final note = controller.notes[index];
                  return ListTile(
                    title: Text(note.title),
                    subtitle: Text(note.content),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        controller.deleteNote(note.id!);
                      },
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}