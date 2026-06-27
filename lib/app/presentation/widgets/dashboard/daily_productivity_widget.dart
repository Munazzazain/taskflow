import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_pro/app/providers/task_provider.dart';

class DailyProductivityWidget extends StatelessWidget {
  const DailyProductivityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final completedToday = taskProvider.tasksCompletedToday.length;
        final totalToday = taskProvider.tasks.where((task) {
          final now = DateTime.now();
          final today = DateTime(now.year, now.month, now.day);
          return task.creationDate.year == today.year &&
              task.creationDate.month == today.month &&
              task.creationDate.day == today.day;
        }).length;
        final progress = totalToday == 0 ? 0.0 : completedToday / totalToday;

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today's Productivity",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$completedToday / $totalToday Tasks Completed',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      '${(progress * 100).toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(5),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
