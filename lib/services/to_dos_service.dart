import 'package:hive/hive.dart';
import 'package:notes_sphere/models/todos_model.dart';

class ToDoService {
  List<ToDos> defaultToDos = [
    ToDos(
      title: "Read a Book",
      description: "Read a psycological book",
      date: DateTime.now(),
      time: DateTime.now(),
      isDone: false,
    ),
    ToDos(
      title: "Go for a Walk",
      description: "Go to public park",
      date: DateTime.now(),
      time: DateTime.now(),
      isDone: false,
    ),
    ToDos(
      title: "Open a fixed deposit",
      description: "open at HNB",
      date: DateTime.now(),
      time: DateTime.now(),
      isDone: false,
    ),
  ];

  //create the database reference for  todos
  final _myBox = Hive.box("todos");
  //method to check the user is new
  Future<bool> isNewUser() async {
    return _myBox.isEmpty;
  }

  //create the initial todos if the box is empty
  Future<void> createInitialTodos() async {
    await _myBox.put("todos", defaultToDos);
  }
  //method to load todos

  Future<List<ToDos>> loadToDos() async {
    final dynamic todos = await _myBox.get("todos");
    if (todos != null && todos is List<dynamic>) {
      return todos.cast<ToDos>().toList();
    }
    return [];
  }
  // mark the todo as done

  Future<void> markAsDone(ToDos todo) async {
    try {
      final dynamic allToDoes = await _myBox.get("todos");
      final int index = allToDoes.indexWhere(
        (element) => element.id == todo.id,
      );
      allToDoes[index] = todo;
      await _myBox.put("todos", allToDoes);
    } catch (error) {
      print(error.toString());
    }
  }

  // method to add new task
  Future<void> addTask(ToDos todo) async {
    try {
      final dynamic allToDoes = await _myBox.get("todos");
      allToDoes.add(todo);
      await _myBox.put("todos", allToDoes);
    } catch (error) {
      print(error.toString());
    }
  }

  //method to delete a task
  Future<void> deleteTask(ToDos todo) async {
    try {
      final dynamic allToDoes = await _myBox.get("todos");
      allToDoes.removeWhere((element) => element.id == todo.id);
      await _myBox.put("todos", allToDoes);
    } catch (error) {
      print(error.toString());
    }
  }
}
