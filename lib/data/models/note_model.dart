

import 'package:sqflite_withgetx_clean_architecture/domain/entities/note.dart';

class NoteModel extends Note {

  NoteModel({int? id, required String title, required String content})
  :super(id: id, title: title, content: content);

  factory NoteModel.fromMap(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'],
      title: json['title'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
    };
  }
}