import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_pro/app/config/constants.dart';
import 'package:taskflow_pro/app/providers/task_provider.dart';
import 'package:taskflow_pro/models/task_model.dart';
import 'package:taskflow_pro/themes/app_colors.dart';

class TaskListItemWidget extends StatelessWidget {
  final TaskModel task;

  const TaskListItemWidget({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (value) {
            Provider.of<TaskProvider>(context, listen: false)
                .toggleTaskStatus(task.id);
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text(
          DateFormat.yMMMd().format(task.creationDate),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPriorityIndicator(task.priority),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                Provider.of<TaskProvider>(context, listen: false)
                    .deleteTask(task.id);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityIndicator(TaskPriority priority) {
    Color color;
    switch (priority) {
      case TaskPriority.high:
        color = AppColors.highPriority;
        break;
      case TaskPriority.medium:
        color = AppColors.mediumPriority;
        break;
      case TaskPriority.low:
        color = AppColors.lowPriority;
        break;
      default:
        color = Colors.transparent;
    }
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
