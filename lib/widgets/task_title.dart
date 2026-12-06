import 'package:flutter/material.dart';
import 'package:not/core/colors/app_colors.dart';

class TaskTitle extends StatelessWidget {
  const TaskTitle({required this.title, required this.isCompleted, super.key});

  final String title;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
          color: AppColors.textColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          decoration: isCompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
    );
  }
}
