import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'package:todo_app/home_screen.dart';


void main() async {
  await Hive.initFlutter();

  var box = await Hive.openBox('todoBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
    );
  }
}
