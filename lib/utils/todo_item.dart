import 'package:flutter/material.dart';
import 'package:slidable_flutter/slidable_flutter.dart';

class TodoItem extends StatelessWidget {
  final bool inChecked;
  final String todoText;

  final Function(bool?)? onChanged; // this function will be called when checkbox is tapped

  const TodoItem({
    super.key,
    required this.inChecked,
    required this.todoText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Slidable(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          decoration: BoxDecoration(
            color: Colors.deepPurple[500],
            borderRadius: BorderRadius.circular(12.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Checkbox(value: inChecked, onChanged: onChanged),
              Text(
                todoText,
                style: TextStyle(
                  fontSize: 18.0,
                  color: Colors.white,
                  decoration: inChecked ? TextDecoration.lineThrough : TextDecoration.none,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
