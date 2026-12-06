import 'package:flutter/material.dart';

class TaskCheckbox extends StatelessWidget {
  const TaskCheckbox({
    required this.isCompleted,
    required this.onChanged,
    super.key,
  });

  final bool isCompleted;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      checkColor: Colors.white,
      activeColor: Colors.green.withOpacity(0.8),
      value: isCompleted,
      onChanged: onChanged,
    );
  }
}
