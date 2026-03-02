

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_withgetx_clean_architecture/presentation/bindings/note_binding.dart';
import 'package:sqflite_withgetx_clean_architecture/presentation/pages/note_page.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: NoteBinding(),
      home: NotePage(),
    );
  }
}
