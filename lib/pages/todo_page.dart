import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_dynmic_state_shard/models/task.dart';
import 'package:the_dynmic_state_shard/viewmodels/app_state_viewmodel.dart';
import 'package:the_dynmic_state_shard/widgets/todo_tile_list.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});
  static const String routeName = '/';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddTaskDialog(context);
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text('Todo List'),
      ),
      body: const TodoTileList(),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final parentContext = context; // the good stuff

    TextEditingController taskTitleController = TextEditingController();
    TextEditingController taskDescriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: taskTitleController,
              decoration: const InputDecoration(hintText: 'Enter Task Title'),
            ),
            TextField(
              controller: taskDescriptionController,
              decoration:
                  const InputDecoration(hintText: 'Enter Task Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(parentContext),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () {
                parentContext.read<AppStateViewModel>().addTask(
                      Task(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: taskTitleController.text,
                        description: taskDescriptionController.text,
                        checked: false,
                      ),
                    );
                Navigator.pop(parentContext);
              },
              child: const Text('Add')),
        ],
      ),
    );
  }
}
