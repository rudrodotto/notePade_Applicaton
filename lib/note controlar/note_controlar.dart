import 'package:get/get.dart';
import 'package:my_first_app/model%20class/model_class.dart';

class NoteControlar extends GetxController {
  List<NoteModel> notes = [];

  addNote(String title, String note, String date) {
    notes.add(NoteModel(title, note, date));
    update();
  }

  deletNote(int index){
    notes.removeAt(index);
    update();
  }

  updateNote(int index,NoteModel note){
    notes[index]=note;
    update();

  }
}
