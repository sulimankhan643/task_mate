import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class TaskService {
  static const String _key = 'tasks';

  // Save list of tasks
  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> taskList =
    tasks.map((task) => jsonEncode(task.toJson())).toList();
    await prefs.setStringList(_key, taskList);
  }

  // Load list of tasks
  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? taskList = prefs.getStringList(_key);

    if (taskList != null) {
      return taskList
          .map((taskString) => Task.fromJson(jsonDecode(taskString)))
          .toList();
    }
    return [];
  }
}
