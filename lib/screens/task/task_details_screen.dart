import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskflow_pro/app/config/constants.dart';

import '../../models/task_model.dart';
import '../../themes/app_colors.dart';
import '../../widgets/premium_card.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({super.key, required this.task});

  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task details')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              PremiumCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 24),
                          ),
                        ),
                        Chip(
                          label: Text(task.isCompleted ? 'Completed' : 'Pending'),
                          backgroundColor: task.isCompleted ? AppColors.success.withAlpha(30) : AppColors.warning.withAlpha(30),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _infoRow('Category', task.category.name),
                    _infoRow('Priority', task.priority.name),
                    _infoRow('Created', DateFormat.yMMMd().format(task.creationDate)),
                    const SizedBox(height: 16),
                    const Text('Description', style: TextStyle(color: AppColors.secondaryText)),
                    const SizedBox(height: 8),
                    Text(task.description.isEmpty ? 'No description provided.' : task.description, style: const TextStyle(fontSize: 15)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: AppColors.secondaryText)),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
