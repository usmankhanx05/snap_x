import 'package:flutter/material.dart';
import 'package:snap_x/splash_screen.dart';
import 'package:snap_x/todo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Todo(),
    );
  }
}


