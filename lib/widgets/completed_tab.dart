import 'package:flutter/material.dart';
import 'package:notes_sphere/helpers/snackbar.dart';
import 'package:notes_sphere/models/todos_model.dart';
import 'package:notes_sphere/services/to_dos_service.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/widgets/todo_card.dart';

class CompletedTab extends StatefulWidget {
  final List<ToDos> completedTodos;
  final List<ToDos> incompletedTodos;
  const CompletedTab({
    super.key,
    required this.completedTodos,
    required this.incompletedTodos,
  });

  @override
  State<CompletedTab> createState() => _CompletedTabState();
}

class _CompletedTabState extends State<CompletedTab> {
  final ToDoService toDoService = ToDoService();
  void _markAsUnDone(ToDos todo) async {
    try {
      final ToDos updateTodo = ToDos(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        date: todo.date,
        time: todo.time,
        isDone: false,
      );
      await toDoService.markAsDone(updateTodo);
      setState(() {
        widget.completedTodos.remove(todo);
        widget.incompletedTodos.add(updateTodo);
      });
      AppHelpers.showSnackBar(context, "marked as Undone");
      AppRoutes.routes.go("/todos");
    } catch (error) {
      AppHelpers.showSnackBar(context, "Failed to mark as Undone");

      error.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    setState(() {
      widget.incompletedTodos.sort((a, b) => a.time.compareTo(b.time));
    });
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.kDefaultPadding,
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.completedTodos.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final ToDos todo = widget.completedTodos[index];
                return Dismissible(
                  key: ValueKey(todo.id.toString()),
                  onDismissed: (direction) {
                    try {
                      setState(() {
                        widget.completedTodos.removeAt(index);
                        toDoService.deleteTask(todo);
                      });
                      AppHelpers.showSnackBar(
                        context,
                        "Task deleted successfully",
                      );
                    } catch (error) {
                      AppHelpers.showSnackBar(
                        context,
                        "failed to delete the task",
                      );
                      print(error.toString());
                    }
                  },
                  child: TodoCard(
                    toDo: todo,
                    isCompleted: true,
                    isCheckBoxChecked: () => _markAsUnDone(todo),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
