import 'package:flutter/material.dart';
import 'package:flutter_application_2/todo_model.dart';

class TodoWidget extends StatefulWidget {
  const TodoWidget({super.key, required this.todoModel});
  final TodoModel todoModel;
  @override
  _TodoWidgetState createState() => _TodoWidgetState();
}

class _TodoWidgetState extends State<TodoWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Text(widget.todoModel.title),
          Checkbox(
            value: widget.todoModel.done,
            onChanged: (value) {
              setState(() {
                widget.todoModel.done = value!;
              });
            },
          ),
        ],
      ),
    );
  }
}
