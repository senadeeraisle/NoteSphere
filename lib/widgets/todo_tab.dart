import 'package:flutter/material.dart';
import 'package:notes_sphere/helpers/snackbar.dart';
import 'package:notes_sphere/models/todos_model.dart';
import 'package:notes_sphere/services/to_dos_service.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/widgets/todo_card.dart';

class ToDoTab extends StatefulWidget {
  final List<ToDos> incompletedTodos;
  final List<ToDos> completedTodos;
  const ToDoTab({
    super.key,
    required this.incompletedTodos,
    required this.completedTodos,
  });

  @override
  State<ToDoTab> createState() => _ToDoTabState();
}

class _ToDoTabState extends State<ToDoTab> {
  final ToDoService toDoService = ToDoService();

  //mark a todo as done
  void _markTodoAsDone(ToDos todo) async {
    try {
      final ToDos updatedTodo = ToDos(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        date: todo.date,
        time: todo.time,
        isDone: true,
      );
      await toDoService.markAsDone(updatedTodo);
      //show snack bar
      AppHelpers.showSnackBar(context, "Marked as done");
      setState(() {
        widget.incompletedTodos.remove(todo);
        widget.completedTodos.add(updatedTodo);
      });
      AppRoutes.routes.go("/todos");
    } catch (error) {
      error.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    setState(() {
      widget.incompletedTodos.sort((a, b) => a.time.compareTo(b.time));
    });
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: widget.incompletedTodos.length,
              itemBuilder: (context, index) {
                final ToDos toDo = widget.incompletedTodos[index];
                return Dismissible(
                  key: ValueKey(toDo.id.toString()),
                  direction: DismissDirection.startToEnd,
                  onDismissed: (direction) {
                    try {
                      setState(() {
                        widget.incompletedTodos.removeAt(index);
                        toDoService.deleteTask(toDo);
                      });
                      AppHelpers.showSnackBar(
                        context,
                        "Task deleted successfully",
                      );
                    } catch (error) {
                      AppHelpers.showSnackBar(
                        context,
                        "Failed to delete the Todo",
                      );
                      print(error.toString());
                    }
                  },
                  child: TodoCard(
                    toDo: toDo,
                    isCompleted: false,
                    isCheckBoxChecked: () => _markTodoAsDone(toDo),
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
