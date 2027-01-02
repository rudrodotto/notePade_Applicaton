import 'package:flutter/material.dart';
import 'package:my_first_app/home_page.dart';

void main(){
    runApp(const MyApp()); //Application
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        home: HomePage(),
        debugShowCheckedModeBanner: false,
    );
  }
}