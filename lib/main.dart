import 'package:flutter/material.dart';
import 'package:leoNotes/pages/Home_Screen.dart';

void main() {
  runApp(mainApp());
}

class mainApp extends StatelessWidget {
  const mainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

 
 

