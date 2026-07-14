import 'package:flutter/material.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/services/note_service.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/text_styles.dart';
import 'package:notes_sphere/widgets/note_bottom_sheet.dart';
import 'package:notes_sphere/widgets/notes_card.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final NoteService noteService = NoteService();

  List<Note> allNotes = [];

  Map<String, List<Note>> notesWithCategory = {};

  @override
  void initState() {
    super.initState();
    checkAndCreateData();
  }

  //method to check whether the user is new
  void checkAndCreateData() async {
    final bool isNewUser = await noteService.isUserNew();
    if (isNewUser) {
      await noteService.createInitialNotes();
    }
    _loadNotes();
  }

  //load the notes
  Future<void> _loadNotes() async {
    final List<Note> loadedNotes = await noteService.loadNotes();
    final Map<String, List<Note>> notesByGategory = noteService
        .getNotesByCategoryMap(loadedNotes);
    setState(() {
      allNotes = loadedNotes;
      notesWithCategory = notesByGategory;
    });
  }

  void openBottomSheet() {
    showModalBottomSheet(
      barrierColor: Colors.black.withValues(alpha: 0.7),
      context: context,
      builder: (context) {
        return CategoryInputBottomSheet(
          onNewCategory: () {
            Navigator.pop(context);
            AppRoutes.routes.push("/create-note", extra: true);
          },
          onNewNote: () {
            Navigator.pop(context);
            AppRoutes.routes.push("/create-note", extra: false);
          },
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
            AppRoutes.routes.go("/");
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openBottomSheet,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
          side: const BorderSide(color: AppColors.kWhiteColor, width: 2),
        ),
        child: const Icon(Icons.add, color: AppColors.kWhiteColor, size: 30),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.kDefaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Notes", style: AppTextStyles.appTitle),
              const SizedBox(height: 30),
              GridView.builder(
                itemCount: notesWithCategory.length,
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppConstants.kDefaultPadding,
                  mainAxisSpacing: AppConstants.kDefaultPadding,
                  childAspectRatio: 6 / 4,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      AppRoutes.routes.push(
                        "/category",
                        extra: notesWithCategory.keys.elementAt(index),
                      );
                    },
                    child: NotesCard(
                      noteCategory: notesWithCategory.keys.elementAt(index),
                      noOfNotes: notesWithCategory.values
                          .elementAt(index)
                          .length,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
