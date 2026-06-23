import 'package:flutter/material.dart';
import 'package:notes_sphere/utils/router.dart';

class TodosPage extends StatefulWidget {
  const TodosPage({super.key});

  @override
  State<TodosPage> createState() => _TodosPageState();
}

class _TodosPageState extends State<TodosPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            AppRoutes.routes.go("/");
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      
    );
  }
}
