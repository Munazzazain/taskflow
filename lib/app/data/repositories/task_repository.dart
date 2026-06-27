import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow_pro/app/config/constants.dart';
import 'package:taskflow_pro/models/task_model.dart';

class TaskRepository {
  final SharedPreferences _prefs;

  TaskRepository(this._prefs);

  Future<void> saveTask(TaskModel task) async {
    final tasks = await getTasks();
    tasks.add(task);
    await _prefs.setString(AppConstants.tasksKey, json.encode(tasks.map((t) => t.toMap()).toList()));
  }

  Future<List<TaskModel>> getTasks() async {
    final tasksString = _prefs.getString(AppConstants.tasksKey);
    if (tasksString != null) {
      final List<dynamic> taskList = json.decode(tasksString);
      return taskList.map((taskMap) => TaskModel.fromMap(taskMap)).toList();
    }
    return [];
  }

  Future<void> updateTask(TaskModel task) async {
    final tasks = await getTasks();
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      await _prefs.setString(AppConstants.tasksKey, json.encode(tasks.map((t) => t.toMap()).toList()));
    }
  }

  Future<void> deleteTask(String taskId) async {
    final tasks = await getTasks();
    tasks.removeWhere((t) => t.id == taskId);
    await _prefs.setString(AppConstants.tasksKey, json.encode(tasks.map((t) => t.toMap()).toList()));
  }
}
