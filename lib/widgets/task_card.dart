import 'package:flutter/material.dart';
import 'package:not/core/colors/app_colors.dart';
import 'package:not/widgets/task_checkbox.dart';
import 'package:not/widgets/task_date.dart';
import 'package:not/widgets/task_delete_button.dart';
import 'package:not/widgets/task_title.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    required this.title,
    required this.date,
    required this.isCompleted,
    required this.onCompletedChanged,
    required this.onDelete,
    super.key,
  });

  final String title;
  final DateTime date;
  final bool isCompleted;
  final ValueChanged<bool?> onCompletedChanged;
  final VoidCallback onDelete;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          TaskTitle(title: title, isCompleted: isCompleted),
          Row(
            children: [
              TaskCheckbox(
                isCompleted: isCompleted,
                onChanged: onCompletedChanged,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [TaskDate(date: date, isCompleted: isCompleted)],
                ),
              ),
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 1,
                      horizontal: 5,
                    ),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isCompleted
                          ? Colors.green.withOpacity(0.2)
                          : Colors.red.withOpacity(0.2),
                    ),
                    child: isCompleted
                        ? Row(
                            children: [
                              Text(
                                'Completed',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(width: 5),
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 16,
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              const Icon(
                                Icons.cancel,
                                color: Colors.red,
                                size: 16,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Pending',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                  ),
                  VerticalDivider(
                    color: AppColors.textColor,
                    thickness: 1,
                    width: 5,
                  ),
                  TaskDeleteButton(onPressed: onDelete),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
