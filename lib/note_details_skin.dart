import 'package:flutter/material.dart';
import 'package:my_first_app/model%20class/model_class.dart';

class NoteDetailsSkin extends StatelessWidget {
  final NoteModel note;

  const NoteDetailsSkin({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: const Text("Note Details"),
      ),

      body: ListView(
        children: [
          SizedBox(
            height: 150,
            child: Card(
              color: Colors.deepOrange,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            
                          },
                          child: Icon(Icons.copy, color: Colors.white),
                        ),
                        SizedBox(width: 20),
                        InkWell(
                          onTap: () {},
                          child: Icon(
                            Icons.share_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        note.noteTitle,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SelectableText(
                        note.note,
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
