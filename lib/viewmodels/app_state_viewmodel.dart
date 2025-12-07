import 'package:flutter/material.dart';
import 'package:the_dynmic_state_shard/models/app_state.dart';
import 'package:the_dynmic_state_shard/models/task.dart';

class AppStateViewModel with ChangeNotifier {
  AppState _appState = const AppState();
  List<Task> get tasks => _appState.tasks;
  void addTask(Task task) {
    _appState = _appState.copyWith(tasks: [..._appState.tasks, task]);
    notifyListeners();
  }

  void removeTask(Task task) {
    _appState = _appState.copyWith(
        tasks:
            _appState.tasks.where((element) => element.id != task.id).toList());
    notifyListeners();
  }

  void updateTask(int index, Task task) {
    List<Task> updatedTasks = List.from(_appState.tasks);
    updatedTasks[index] = updatedTasks[index].copyWith(checked: task.checked);

    _appState = _appState.copyWith(tasks: updatedTasks);
    notifyListeners();
  }
}
