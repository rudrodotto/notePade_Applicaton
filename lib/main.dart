import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:my_first_app/note_skin.dart';
void main(){
  runApp(const MyApp()); //Application
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home:NoteSkin(),
      debugShowCheckedModeBanner: false,
    );
  }
}