import 'package:flutter/material.dart';
import 'package:notes_sphere/helpers/snackbar.dart';
import 'package:notes_sphere/models/todos_model.dart';
import 'package:notes_sphere/pages/inherited_widget.dart';
import 'package:notes_sphere/services/to_dos_service.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/text_styles.dart';
import 'package:notes_sphere/widgets/completed_tab.dart';
import 'package:notes_sphere/widgets/todo_tab.dart';

class TodosPage extends StatefulWidget {
  const TodosPage({super.key});

  @override
  State<TodosPage> createState() => _TodosPageState();
}

class _TodosPageState extends State<TodosPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabContraller;
  final TextEditingController _taskContraller = TextEditingController();

  late List<ToDos> allToDos = [];
  late List<ToDos> incompletedToDos = [];
  late List<ToDos> completedToDos = [];

  final ToDoService toDoService = ToDoService();

  @override
  void dispose() {
    _taskContraller.dispose();
    _tabContraller.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _tabContraller = TabController(length: 2, vsync: this);
    _checkIfUserIsNew();
  }

  Future<void> _checkIfUserIsNew() async {
    final bool isNewUser = await toDoService.isNewUser();
    if (isNewUser) {
      await toDoService.createInitialTodos();
    }
    await _loadToDos();
  }

  Future<void> _loadToDos() async {
    final List<ToDos> loadedToDos = await toDoService.loadToDos();
    setState(() {
      allToDos = loadedToDos;
      incompletedToDos = allToDos.where((todo) => !todo.isDone).toList();
      completedToDos = allToDos.where((todo) => todo.isDone).toList();
    });
  }

  //method to add new task
  void _addNewTask() async {
    try {
      if (_taskContraller.text.isNotEmpty) {
        ToDos newTodo = ToDos(
          title: _taskContraller.text,
          description: _taskContraller.text,
          date: DateTime.now(),
          time: DateTime.now(),
          isDone: false,
        );
        await toDoService.addTask(newTodo);
        _taskContraller.clear();
        _loadToDos();
        if (ToDOData.of(context) != null) {
          ToDOData.of(context)!.onTodosChanged(allToDos);
        }
        AppHelpers.showSnackBar(context, "Added todo successfully");
        Navigator.pop(context);
      }
    } catch (error) {
      AppHelpers.showSnackBar(context, "Failed to Add todo successfully");

      print(error.toString());
    }
  }

  //open popup window for add new task
  void _cratePopupModel(BuildContext context) {
    showDialog(
      barrierColor: Colors.black.withValues(alpha: 0.7),
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.kCardColor,
          title: Text(
            "Add Task",
            style: AppTextStyles.appSubTitle.copyWith(fontSize: 22),
          ),
          content: TextFormField(
            controller: _taskContraller,
            style: AppTextStyles.appBody,
            decoration: InputDecoration(
              hintText: "Enter your task here",
              hintStyle: AppTextStyles.appDescription.copyWith(
                color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                fontSize: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              style: const ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.kFabColor),
              ),
              onPressed: () {
                _addNewTask();
              },
              child: const Text("Save Task", style: AppTextStyles.appButton),
            ),
            TextButton(
              style: const ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.kBgColor),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Cancel", style: AppTextStyles.appButton),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            AppRoutes.routes.push("/");
          },
          icon: const Icon(Icons.arrow_back),
        ),
        bottom: TabBar(
          dividerHeight: 0,
          controller: _tabContraller,
          tabs: [
            const Tab(child: Text("ToDo", style: AppTextStyles.appDescription)),
            const Tab(
              child: Text("Completed", style: AppTextStyles.appDescription),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _cratePopupModel(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(100),
          side: const BorderSide(color: AppColors.kWhiteColor, width: 2),
        ),
        child: const Icon(Icons.add, color: AppColors.kWhiteColor, size: 30),
      ),
      body: TabBarView(
        controller: _tabContraller,
        children: [
          ToDoTab(
            incompletedTodos: incompletedToDos,
            completedTodos: completedToDos,
          ),
          CompletedTab(
            completedTodos: completedToDos,
            incompletedTodos: incompletedToDos,
          ),
        ],
      ),
    );
  }
}
