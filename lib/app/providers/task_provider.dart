import 'package:flutter/material.dart';
import 'package:taskflow_pro/app/config/constants.dart';
import 'package:taskflow_pro/app/data/repositories/task_repository.dart';
import 'package:taskflow_pro/models/task_model.dart';
import 'package:uuid/uuid.dart';

class TaskProvider with ChangeNotifier {
  final TaskRepository _taskRepository;
  List<TaskModel> _tasks = [];

  TaskProvider(this._taskRepository) {
    loadTasks();
  }

  List<TaskModel> get tasks => _tasks;

  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((task) => task.isCompleted).length;
  int get pendingTasks => totalTasks - completedTasks;
  double get completionPercentage => totalTasks == 0 ? 0 : completedTasks / totalTasks;

  List<TaskModel> get tasksCompletedToday {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _tasks
        .where((task) =>
            task.isCompleted &&
            task.creationDate.year == today.year &&
            task.creationDate.month == today.month &&
            task.creationDate.day == today.day)
        .toList();
  }

  Future<void> loadTasks() async {
    _tasks = await _taskRepository.getTasks();
    notifyListeners();
  }

  Future<void> addTask({
    required String title,
    required String description,
    required TaskCategory category,
    required TaskPriority priority,
  }) async {
    final task = TaskModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      category: category,
      priority: priority,
      creationDate: DateTime.now(),
    );
    await _taskRepository.saveTask(task);
    _tasks.add(task);
    notifyListeners();
  }

  Future<void> updateTask(TaskModel task) async {
    await _taskRepository.updateTask(task);
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      notifyListeners();
    }
  }

  Future<void> deleteTask(String taskId) async {
    await _taskRepository.deleteTask(taskId);
    _tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
  }

  void toggleTaskStatus(String taskId) {
    final task = _tasks.firstWhere((t) => t.id == taskId);
    task.isCompleted = !task.isCompleted;
    updateTask(task);
  }
}
