import 'package:hive/hive.dart';
import 'package:notes_sphere/models/notes_model.dart';

class NoteService {
  // Defalut Notes
  List<Note> defalutNotes = [
    Note(
      title: "Meeting Notes",
      category: "Work",
      description:
          "Discussed project deadlines and deliverables. Assigned tasks to team members and set up follow-up meetings to track progress.",
      date: DateTime.now(),
    ),
    Note(
      title: "Grocery List",
      category: "Personal",
      description:
          "Bought milk, eggs, bread, fruits, and vegetables from the local grocery store. Also added some snacks for the week.",
      date: DateTime.now(),
    ),
    Note(
      title: "Book Recommendations",
      category: "Hobby",
      description:
          "Recently read 'Sapiens' by Yuval Noah Harari, which offered fascinating insights into the history of humankind. Also enjoyed 'Atomic Habits' by James Clear, a practical guide to building good habits and breaking bad ones.",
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
}
