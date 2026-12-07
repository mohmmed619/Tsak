import 'package:flutter/material.dart';
import 'package:not/widgets/task_progress_bar.dart';

class TaskSummaryCard extends StatelessWidget {
  const TaskSummaryCard({
    super.key,
    required this.completedCount,
    required this.totalCount,
    required this.progress,
  });

  final int completedCount;
  final int totalCount;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF6256CC).withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$completedCount of $totalCount completed tasks'),
              Text('${(progress * 100).round()}%'),
            ],
          ),
          const SizedBox(height: 10),
          TaskProgressBar(value: progress),
        ],
      ),
    );
  }
}

