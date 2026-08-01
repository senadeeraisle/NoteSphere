import 'package:flutter/material.dart';
import 'package:notes_sphere/models/todos_model.dart';

class ToDOData extends InheritedWidget {
  final List<ToDos> todo;
  final Function(List<ToDos>) onTodosChanged;

  const ToDOData({
    super.key,
    required super.child,
    required this.todo,
    required this.onTodosChanged,
  });
  static ToDOData? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ToDOData>();
  }

  @override
  bool updateShouldNotify(covariant ToDOData oldWidget) {
    return todo != oldWidget.todo;
  }
}
