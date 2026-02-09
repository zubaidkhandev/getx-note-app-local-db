import 'package:get/get.dart';
import '../models/note_model.dart';

class NoteController extends GetxController {
  var notes = <Note>[].obs;

  void addNote(String title, String content) {
    notes.add(Note(title: title, content: content));
  }

  void updateNote(int index, String title, String content) {
    notes[index] = Note(title: title, content: content);
    notes.refresh();
  }

  void deleteNote(int index) {
    notes.removeAt(index);
  }
}
