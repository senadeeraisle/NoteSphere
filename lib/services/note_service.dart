import 'package:hive/hive.dart';
import 'package:notes_sphere/models/notes_model.dart';
import 'package:uuid/uuid.dart';

class NoteService {
  // Defalut Notes
  List<Note> defalutNotes = [
    Note(
      id: const Uuid().v4(),
      title: "Meeting Notes",
      category: "Work",
      description:
          "Discussed project deadlines and deliverables. Assigned tasks to team members and set up follow-up meetings to track progress.",
      date: DateTime.now(),
    ),
    Note(
      id: const Uuid().v4(),
      title: "Grocery List",
      category: "Personal",
      description:
          "Bought milk, eggs, bread, fruits, and vegetables from the local grocery store. Also added some snacks for the week.",
      date: DateTime.now(),
    ),
    Note(
      id: const Uuid().v4(),
      title: "Book Recommendations",
      category: "Hobby",
      description:
          "Recently read 'Sapiens' by Yuval Noah Harari, which offered fascinating insights into the history of humankind. Also enjoyed 'Atomic Habits' by James Clear, a practical guide to building good habits and breaking bad ones.",
      date: DateTime.now(),
    ),
    Note(
      id: const Uuid().v4(),
      title: "Exam Preparation",
      category: "Education",
      description: "Cover unit 3 section in physics",
      date: DateTime.now(),
    ),
  ];

  //Create a referance to the notes
  final _myBox = Hive.box("notes");

  //check whether the user is new
  Future<bool> isUserNew() async {
    return _myBox.isEmpty;
  }

  //method to create initial notes if the box is empty
  Future<void> createInitialNotes() async {
    if (_myBox.isEmpty) {
      await _myBox.put("notes", defalutNotes);
    }
  }

  //method to load the notes
  Future<List<Note>> loadNotes() async {
    final dynamic notes = _myBox.get("notes");
    if (notes != null && notes is List<dynamic>) {
      return notes.cast<Note>().toList();
    }
    return [];
  }

  //method to add a new note

  Future<void> addNote(Note note) async {
    try {
      final dynamic allNotes = await _myBox.get("notes");
      allNotes.add(note);
      await _myBox.put("notes", allNotes);
    } catch (err) {
      print(err.toString());
    }
  }

  // loop through all notes and create an object where the key is the category and the value is the note in that category
  Map<String, List<Note>> getNotesByCategoryMap(List<Note> allNotes) {
    final Map<String, List<Note>> notesByGategory = {};
    for (final note in allNotes) {
      if (notesByGategory.containsKey(note.category)) {
        notesByGategory[note.category]!.add(note);
      } else {
        notesByGategory[note.category] = [note];
      }
    }
    return notesByGategory;
  }

  // Method to get the note according to the category
  Future<List<Note>> getNotesByCategoryName(String category) async {
    final dynamic allNotes = await _myBox.get("notes");
    final List<Note> notes = [];
    for (final note in allNotes) {
      if (note.category == category) {
        notes.add(note);
      }
    }
    return notes;
  }

  //method to update notes
  Future<void> updateNote(Note note) async {
    try {
      final dynamic allNotes = await _myBox.get("notes");
      final int index = allNotes.indexWhere((element) => element.id == note.id);
      allNotes[index] = note;
      await _myBox.put("notes", allNotes);
    } catch (err) {
      print(err.toString());
    }
  }

  //method to delete notes
  Future<void> deleteNote(String noteId) async {
    try {
      final dynamic allNotes = await _myBox.get("notes");
      allNotes.removeWhere((element) => element.id == noteId);
      await _myBox.put("notes", allNotes);
    } catch (err) {
      print(err.toString());
    }
  }

  //method to get all the categories

  Future<List<String>> loadNoteCategories() async {
    final List<String> categories = [];
    final dynamic allNotes = await _myBox.get("notes");
    for (final note in allNotes) {
      if (!categories.contains(note.category)) {
        categories.add(note.category);
      }
    }
    return categories;
  }
}
