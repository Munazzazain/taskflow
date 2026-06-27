import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_pro/app/presentation/widgets/common/empty_widget.dart';
import 'package:taskflow_pro/app/presentation/widgets/tasks/task_list_item_widget.dart';
import 'package:taskflow_pro/app/providers/task_provider.dart';

class AllTasksScreen extends StatelessWidget {
  const AllTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Tasks'),
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          if (taskProvider.tasks.isEmpty) {
            return const EmptyWidget(message: 'You have no tasks yet.');
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: taskProvider.tasks.length,
            itemBuilder: (context, index) {
              final task = taskProvider.tasks[index];
              return TaskListItemWidget(task: task);
            },
          );
        },
      ),
    );
  }
}
