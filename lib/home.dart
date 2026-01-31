import 'package:flutter/material.dart';
import 'package:flutter_winter_hive_project/widgets/note_form.dart';
import 'package:flutter_winter_hive_project/widgets/notes_view.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              children: [NoteForm(), SizedBox(height: 20), NotesView()],
            ),
          ),
        ),
      ),
    );
  }
}
