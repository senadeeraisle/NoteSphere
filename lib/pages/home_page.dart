import 'package:flutter/material.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/models/todos_model.dart';
import 'package:notes_sphere/pages/inherited_widget.dart';
import 'package:notes_sphere/services/note_service.dart';
import 'package:notes_sphere/services/to_dos_service.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/text_styles.dart';
import 'package:notes_sphere/widgets/home_page_todo_card.dart';
import 'package:notes_sphere/widgets/notes_todo_card.dart';
import 'package:notes_sphere/widgets/progress_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NoteService noteService = NoteService();
  final ToDoService todoService = ToDoService();
  List<Note> allNotes = [];
  List<ToDos> allTodoes = [];
  //load notes
  @override
  void initState() {
    super.initState();
    _isNewUser();
  }

  Future<void> _isNewUser() async {
    final bool isNewUser =
        await noteService.isUserNew() || await todoService.isNewUser();
    if (isNewUser) {
      noteService.createInitialNotes();
      todoService.createInitialTodos();
    }
    _loadTodos();
    _loadnotes();
  }

  Future<void> _loadTodos() async {
    final List<ToDos> loadedTodos = await todoService.loadToDos();
    setState(() {
      allTodoes = loadedTodos;
    });
  }

  Future<void> _loadnotes() async {
    final List<Note> loadedNotes = await noteService.loadNotes();
    setState(() {
      allNotes = loadedNotes;
    });
  }

  @override
  Widget build(BuildContext context) {
    setState(() {
      allTodoes.sort((a, b) => a.date.compareTo(b.date));
    });
    return ToDOData(
      todo: allTodoes,
      onTodosChanged: (todo) {
        setState(() {
          allTodoes = todo;
        });
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text("Notes Sphere", style: AppTextStyles.appTitle),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              const SizedBox(height: AppConstants.kDefaultPadding),
              ProgressCard(
                completedTasks: allTodoes
                    .where((element) => element.isDone)
                    .length,
                totalTasks: allTodoes.length,
              ),
              const SizedBox(height: AppConstants.kDefaultPadding),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    //go to the notes page
                    onTap: () {
                      AppRoutes.routes.go("/notes");
                    },
                    child: NotesToDoCard(
                      icon: Icons.bookmarks_outlined,
                      title: 'Notes',
                      description: '${allNotes.length} notes',
                    ),
                  ),
                  GestureDetector(
                    //go to the todos page
                    onTap: () {
                      AppRoutes.routes.go("/todos");
                    },
                    child: NotesToDoCard(
                      icon: Icons.today_outlined,
                      title: 'To-Do List',
                      description: '${allTodoes.length} Task',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Today's Progress", style: AppTextStyles.appSubTitle),
                  Text("See All", style: AppTextStyles.appButton),
                ],
              ),
              const SizedBox(height: 15),
              allTodoes.isEmpty
                  ? Container(
                      margin: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.07,
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            Text(
                              "No tasks added yet",
                              style: AppTextStyles.appDescription.copyWith(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              style: const ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                  AppColors.kFabColor,
                                ),
                              ),
                              onPressed: () {
                                AppRoutes.routes.go("/todos");
                              },
                              child: const Text(
                                "Add new tasks",
                                style: AppTextStyles.appButton,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Expanded(
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: allTodoes.length,
                        itemBuilder: (context, index) {
                          final ToDos todo = allTodoes[index];
                          return HomePageTodoCard(
                            todoTitle: todo.title,
                            date: todo.date.toString(),
                            time: todo.time.toString(),
                            isDone: todo.isDone,
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
