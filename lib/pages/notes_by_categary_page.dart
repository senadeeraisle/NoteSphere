import 'package:flutter/material.dart';
import 'package:notes_sphere/helpers/snackbar.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/services/note_service.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/text_styles.dart';
import 'package:notes_sphere/widgets/note_by_category_card.dart';

class NotesByCategaryPage extends StatefulWidget {
  final String category;
  const NotesByCategaryPage({super.key, required this.category});

  @override
  State<NotesByCategaryPage> createState() => _NotesByCategaryPageState();
}

class _NotesByCategaryPageState extends State<NotesByCategaryPage> {
  List<Note> noteList = [];
  final NoteService noteService = NoteService();
  @override
  void initState() {
    super.initState();
    _loadNotesByCategory();
  }

  //load all notes by category
  Future<void> _loadNotesByCategory() async {
    noteList = await noteService.getNotesByCategoryName(widget.category);
    setState(() {});
  }

  //edit note
  void editNote(Note note) {
    AppRoutes.routes.push("/edit-note", extra: note);
  }

  //delete note
  Future<void> _deleteNote(String id) async {
    try {
      await noteService.deleteNote(id);
      if (context.mounted) {
        AppHelpers.showSnackBar(context, "The message deleted successfully");
      }
    } catch (error) {
      if (context.mounted) {
        AppHelpers.showSnackBar(context, "An error deleting the message");
      }
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            AppRoutes.routes.push("/notes");
          },
          icon: const Icon(Icons.arrow_back),
          color: AppColors.kWhiteColor,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.kDefaultPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              Text(widget.category, style: AppTextStyles.appTitle),
              const SizedBox(height: 30),
              GridView.builder(
                itemCount: noteList.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppConstants.kDefaultPadding,
                  mainAxisSpacing: AppConstants.kDefaultPadding,
                  childAspectRatio: 6 / 10,
                ),
                itemBuilder: (context, index) {
                  return NoteByCategoryCard(
                    noteTitle: noteList[index].title,
                    noteContent: noteList[index].description,
                    deleteNote: () async {
                      await _deleteNote(noteList[index].id);
                      setState(() {
                        noteList.removeAt(index);
                      });
                    },
                    editNote: () async {
                      editNote(noteList[index]);
                    },
                    goToSingleNote: () {
                      AppRoutes.routes.push(
                        "/single-note-page",
                        extra: noteList[index],
                      );
                    },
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
