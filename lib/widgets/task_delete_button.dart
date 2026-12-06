import 'package:flutter/material.dart';

class TaskDeleteButton extends StatelessWidget {
  const TaskDeleteButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        Icons.delete_forever_rounded,
        color: Colors.red.withOpacity(0.8),
        size: 30,
      ),
    );
  }
}
