import 'package:flutter/material.dart';
import 'package:not/core/colors/app_colors.dart';

class TaskDate extends StatelessWidget {
  const TaskDate({required this.date, super.key, required this.isCompleted});

  final DateTime date;
  final bool isCompleted;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          isCompleted ? " اليوم" : "غداً",
          style: const TextStyle(
            color: AppColors.textColor,
            fontFamily: 'Arial',
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        Text(
          date.toLocal().toString().substring(0, 16),
          style: const TextStyle(color: AppColors.textColor, fontSize: 10),
        ),
      ],
    );
  }
}
