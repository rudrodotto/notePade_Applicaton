import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:my_first_app/model%20class/model_class.dart';
import 'package:my_first_app/note%20controlar/note_controlar.dart';
import 'package:my_first_app/note_details_skin.dart';

class NoteSkin extends StatelessWidget {
  new({super.key});

  NoteControlar noteControlar = Get.put(NoteControlar());
  TextEditingController titleClt = TextEditingController();
  TextEditingController noteClt = TextEditingController();

  MyTostMassage(String massage, context) {}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu, color: Colors.white),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        title: Text(
          "NotePad",
          style: TextStyle(
            color: Colors.white,
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Icon(Icons.notifications_outlined, color: Colors.white),
          SizedBox(width: 12),
          Icon(
            Icons.search_outlined,
            color: Colors.white,
            shadows: [Shadow(color: Colors.black, offset: Offset(2, 2))],
          ),
        ],
      ),

      body: GetBuilder<NoteControlar>(
        builder: (_) {
          return ListView.builder(
            itemCount: noteControlar.notes.length,
            itemBuilder: (context, index) {
              NoteModel note = noteControlar.notes[index];
              return ListTile(
                onTap: () {
                  Get.to(() => NoteDetailsSkin(note: note));
                },

                title: Text(note.noteTitle),
                subtitle: Text(
                  note.note,
                  maxLines: 2,
                  overflow: TextOverflow.fade,
                ),
                trailing: SizedBox(
                  width: 60.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () {
                          _showUpdeteDialog(context, index, note);
                        },
                        child: Icon(Icons.edit, color: Colors.black54),
                      ),
                      InkWell(
                        onTap: () {
                          noteControlar.deletNote(index);
                          Get.snackbar("", "Note delete successfully!");
                        },
                        child: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        mini: false,
        elevation: 15,
        backgroundColor: Colors.deepOrange,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          _showDialog(context);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: Colors.deepOrange,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined,color: Colors.white,),label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline,color: Colors.white,),label: ""),
        ]
      ),
    );
  }

  _showUpdeteDialog(BuildContext context, int index, NoteModel note) {
    titleClt.text = note.noteTitle;
    noteClt.text = note.note;
    showDialog(
      context: context,
      builder: (_) {
        return Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              title: Center(
                child: Text(
                  "Updete Note",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              backgroundColor: Colors.deepOrange,
              content: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: titleClt,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10.0),
                        hintText: "Enter Note Title",
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: noteClt,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10.0),
                        hintText: "Enter Note... ",
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),

              actions: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.deepOrange,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                InkWell(
                  onTap: () {
                    String date = DateTime.now().toString();
                    if (titleClt.text.isNotEmpty && noteClt.text.isNotEmpty) {
                      NoteModel _note = NoteModel(
                        titleClt.text,
                        noteClt.text,
                        date,
                      );
                      noteControlar.updateNote(index, _note);
                      titleClt.clear();
                      noteClt.clear();
                    }
                    Get.back();
                    Get.snackbar("", "Note updated successfully!");
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        "updete",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              title: Center(
                child: Text("Add Note", style: TextStyle(color: Colors.white)),
              ),
              backgroundColor: Colors.deepOrange,
              content: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: titleClt,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10.0),
                        hintText: "Enter Note Title",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: noteClt,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 10.0),
                        hintText: "Enter Note... ",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),

              actions: [
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.deepOrange,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                InkWell(
                  onTap: () {
                    String date = DateTime.now().toString();
                    if (titleClt.text.isNotEmpty && noteClt.text.isNotEmpty) {
                      noteControlar.addNote(titleClt.text, noteClt.text, date);
                      titleClt.clear();
                      noteClt.clear();
                    }
                    Get.back();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        "Save",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
