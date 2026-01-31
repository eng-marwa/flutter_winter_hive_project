import 'package:flutter/material.dart';
import 'package:flutter_winter_hive_project/model/note.dart';
import 'package:flutter_winter_hive_project/my_app.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  await Hive.openBox<Note>('notes');
  runApp(const MyApp());
}
