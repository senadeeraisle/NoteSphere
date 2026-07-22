import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/pages/create_new_note.dart';
import 'package:notes_sphere/pages/edit_note_page.dart';
import 'package:notes_sphere/pages/home_page.dart';
import 'package:notes_sphere/pages/notes_by_categary_page.dart';
import 'package:notes_sphere/pages/notes_page.dart';
import 'package:notes_sphere/pages/single_note_page.dart';
import 'package:notes_sphere/pages/todos_page.dart';

class AppRoutes {
  static final routes = GoRouter(
    navigatorKey: GlobalKey<NavigatorState>(),
    initialLocation: "/",
    debugLogDiagnostics: false,
    routes: [
      //home page
      GoRoute(
        path: "/",
        builder: (context, state) {
          return const HomePage();
        },
      ),
      //notes page
      GoRoute(
        name: "notes",
        path: "/notes",
        builder: (context, state) {
          return const NotesPage();
        },
      ),
      /*toDo page*/
      GoRoute(
        name: "todos",
        path: "/todos",
        builder: (context, state) {
          return const TodosPage();
        },
      ),
      GoRoute(
        name: "category",
        path: "/category",
        builder: (context, state) {
          final String category = state.extra as String;
          return NotesByCategaryPage(category: category);
        },
      ),
      GoRoute(
        name: "create-note",
        path: "/create-note",
        builder: (context, state) {
          final bool isNewCategoryVar = state.extra as bool;
          return CreateNewNote(isNewCategory: isNewCategoryVar);
        },
      ),
      GoRoute(
        name: "edit note",
        path: "/edit-note",
        builder: (context, state) {
          final Note note = state.extra as Note;
          return EditNotePage(note: note);
        },
      ),
      GoRoute(
        name: "single note page",
        path: "/single-note-page",
        builder: (context, state) {
          final Note note = state.extra as Note;
          return SingleNotePage(note: note);
        },
      ),
    ],
  );
}
