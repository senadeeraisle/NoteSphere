import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/models/todos_model.dart';
import 'package:notes_sphere/pages/inherited_widget.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/theme_data.dart';

void main() async {
  //initialize Hive
  await Hive.initFlutter();
  //register adapters
  Hive.registerAdapter(NoteAdapter());
  Hive.registerAdapter(ToDosAdapter());
  //open hive boxes
  await Hive.openBox("notes");
  await Hive.openBox("todos");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToDOData(
      todo: [],
      onTodosChanged: (p0) {},
      child: MaterialApp.router(
        title: "Notes Sphere",
        debugShowCheckedModeBanner: false,
        theme: ThemeClass.darkTheme.copyWith(
          textTheme: GoogleFonts.dmSansTextTheme(Theme.of(context).textTheme),
        ),
        routerConfig: AppRoutes.routes,
      ),
    );
  }
}
