import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_sphere/pages/home_page.dart';
import 'package:notes_sphere/pages/notes_page.dart';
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
          return HomePage();
        },
      ),
      //notes page
      GoRoute(
        name: "notes",
        path: "/notes",
        builder: (context, state) {
          return NotesPage();
        },
      ),
      /*toDo page*/
      GoRoute(
        name: "todos",
        path: "/todos",
        builder: (context, state) {
          return TodosPage();
        },
      ),
    ],
  );
}
