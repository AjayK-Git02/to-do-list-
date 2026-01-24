import 'package:flutter/material.dart';
import 'package:todo_app/utils/todo_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List TodoList = [
    {"todoText": "Buy groceries", "inChecked": false},
    {"todoText": "Walk the dog", "inChecked": true},
    {"todoText": "Read a book", "inChecked": false},
    {"todoText": "Exercise", "inChecked": true},
    {"todoText": "Call mom", "inChecked": false},
  ];

  void checkedChanged(bool? value, int index) {
    setState(() {
      TodoList[index][0] = !TodoList[index][0];
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: const Text('To-Do App'),
        backgroundColor: Colors.purple,
        centerTitle: true,
        elevation: 10,
        shadowColor: Colors.purpleAccent,
      ),
      body: ListView.builder(itemBuilder: (context, index){
        return TodoItem(
          todoText: TodoList[index]["todoText"],
          inChecked: TodoList[index]["inChecked"],
          onChanged: (value) => checkedChanged(value, index),
        );  
      }, itemCount: TodoList.length),
    );
  }
}
