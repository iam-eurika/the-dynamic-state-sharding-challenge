import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_dynmic_state_shard/models/task.dart';
import 'package:the_dynmic_state_shard/viewmodels/app_state_viewmodel.dart';
import 'package:the_dynmic_state_shard/widgets/todo_tile.dart';

class TodoTileList extends StatelessWidget {
  const TodoTileList({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<AppStateViewModel, List<Task>>(
        selector: (context, value) => value.tasks,
        builder: (context, tasks, child) => ListView.builder(
            itemBuilder: (context, index) => TodoTile(tasks[index], (value) {
                  Task task = tasks[index].copyWith(checked: value);
                  context.read<AppStateViewModel>().updateTask(index, task);
                }),
            itemCount: tasks.length));
  }
}
