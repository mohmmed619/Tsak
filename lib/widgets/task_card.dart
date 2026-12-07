import 'package:flutter/material.dart';
import 'package:not/models/task_model.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        decoration: BoxDecoration(
          color: task.isCompleted
              ? const Color(0xFFE8E4FF).withValues(alpha: 0.4)
              : Colors.white,
          border: Border.all(color: const Color(0xFFE0E0E0)),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: CheckboxListTile(
                  value: task.isCompleted,
                  onChanged: (_) => onToggle(),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      color: task.isCompleted
                          ? const Color(0xFF68647D)
                          : const Color(0xFF211D35),
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: const Color(0xFF68647D),
                      decorationThickness: 1.5,
                    ),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Delete task',
              icon: const Icon(Icons.delete_forever),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
