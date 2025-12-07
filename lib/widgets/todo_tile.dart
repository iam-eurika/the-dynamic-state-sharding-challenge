import 'package:flutter/material.dart';
import 'package:the_dynmic_state_shard/models/task.dart';
import 'package:the_dynmic_state_shard/pages/add_todo_page.dart';

class TodoTile extends StatelessWidget {
  const TodoTile(this.task, this.onCheckedChange, {super.key});
  final Task task;
  final ValueChanged<bool> onCheckedChange;
  @override
  Widget build(BuildContext context) {
    return ListTile(
        onTap: () {
          Navigator.pushNamed(context, AddTodoPage.routeName);
        },
        title: Text(task.title),
        subtitle: Text(task.description),
        trailing: Checkbox(
            value: task.checked,
            onChanged: (value) {
              onCheckedChange(value ?? false);
            }));
  }
}
