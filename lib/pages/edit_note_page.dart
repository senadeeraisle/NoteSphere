import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_sphere/helpers/snackbar.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:notes_sphere/services/note_service.dart';
import 'package:notes_sphere/utils/colors.dart';
import 'package:notes_sphere/utils/constants.dart';
import 'package:notes_sphere/utils/router.dart';
import 'package:notes_sphere/utils/text_styles.dart';

class EditNotePage extends StatefulWidget {
  final Note note;
  const EditNotePage({super.key, required this.note});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  List<String> categories = [];
  final NoteService noteService = NoteService();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController noteTitlController = TextEditingController();
  final TextEditingController noteContentController = TextEditingController();
  String category = "";

  @override
  void dispose() {
    noteTitlController.dispose();
    noteContentController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    noteTitlController.text = widget.note.title;
    noteContentController.text = widget.note.description;
    category = widget.note.category;
    super.initState();
    _loadCategories();
  }

  Future _loadCategories() async {
    categories = await noteService.loadNoteCategories();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Note", style: AppTextStyles.appSubTitle),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: AppConstants.kDefaultPadding,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: DropdownButtonFormField(
                        initialValue: widget.note.category,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please select a category";
                          }
                          return null;
                        },
                        style: TextStyle(
                          color: AppColors.kWhiteColor,
                          fontFamily: GoogleFonts.dmSans().fontFamily,
                          fontWeight: FontWeight.w500,
                        ),
                        isExpanded: false,
                        hint: const Text("category"),
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              color: AppColors.kWhiteColor.withValues(
                                alpha: 0.5,
                              ),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                              color: AppColors.kWhiteColor,
                              width: 2,
                            ),
                          ),
                        ),
                        items: categories.map((String category) {
                          return DropdownMenuItem<String>(
                            alignment: Alignment.centerLeft,
                            value: category,
                            child: Text(
                              category,
                              style: AppTextStyles.appButton,
                            ),
                          );
                        }).toList(),
                        onChanged: (String? value) {
                          setState(() {
                            category = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 30),

                    //Title field
                    TextFormField(
                      controller: noteTitlController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a title";
                        }
                        return null;
                      },
                      maxLines: 2,
                      style: const TextStyle(
                        color: AppColors.kWhiteColor,
                        fontSize: 30,
                      ),
                      decoration: InputDecoration(
                        hintText: "Note Title",
                        hintStyle: TextStyle(
                          color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                    const SizedBox(height: 30),

                    //Note content field
                    TextFormField(
                      controller: noteContentController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a content";
                        }
                        return null;
                      },
                      maxLines: 12,
                      style: const TextStyle(
                        color: AppColors.kWhiteColor,
                        fontSize: 20,
                      ),
                      decoration: InputDecoration(
                        hintText: "Note Content",
                        hintStyle: TextStyle(
                          color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Divider(
                      color: AppColors.kWhiteColor.withValues(alpha: 0.5),
                      thickness: 1,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          style: const ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              AppColors.kFabColor,
                            ),
                          ),
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              try {
                                await noteService.updateNote(
                                  Note(
                                    title: noteTitlController.text,
                                    category: category,
                                    description: noteContentController.text,
                                    date: DateTime.now(),
                                    id: widget.note.id,
                                  ),
                                );
                                AppRoutes.routes.push(
                                  "/category",
                                  extra: widget.note.category,
                                );
                                if (context.mounted) {
                                  AppHelpers.showSnackBar(
                                    context,
                                    "The note updated successfully",
                                  );
                                }
                                noteContentController.clear();
                                noteContentController.clear();
                              } catch (error) {
                                if (context.mounted) {
                                  AppHelpers.showSnackBar(
                                    context,
                                    "Error updating the note",
                                  );
                                }
                                print(error.toString());
                              }
                            }
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              "Update Note",
                              style: AppTextStyles.appButton,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
