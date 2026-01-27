

import 'package:hive/hive.dart';

class TodoDataBase {
  // Database connection and methods would be defined here
   List todoList = [];

  final _myBox = Hive.box('todoBox');

  void createInitialData() {
    todoList = [
      ["TODO", false],
      ["TODO", false],
    ];
  }

 void loadData() {
    todoList = _myBox.get('TODOLIST');
  }

  void updateDatabase() {
    _myBox.put('TODOLIST', todoList);
  }

}