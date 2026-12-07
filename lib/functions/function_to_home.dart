import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not/cubit/add_not/task_cubit.dart';
import 'package:not/functions/task_sheet.dart';
import 'package:not/models/task_model.dart';

List<TaskModel> filterTasks(
  List<TaskModel> tasks,
  int selectedFilter, {
  String searchQuery = '',
}) {
  final query = searchQuery.trim().toLowerCase();

  return tasks.where((task) {
    final matchesStatus = switch (selectedFilter) {
      1 => !task.isCompleted,
      2 => task.isCompleted,
      _ => true,
    };
    final matchesSearch = task.title.toLowerCase().contains(query);

    return matchesStatus && matchesSearch;
  }).toList();
}

Future<void> addTask(BuildContext context) async {
  final title = await showAddTaskSheet(context);

  if (title != null && context.mounted) {
    context.read<TaskCubit>().addTask(title);
  }
}

int completedTasks(List<TaskModel> tasks) {
  return tasks.where((task) => task.isCompleted).length;
}

double taskProgress(List<TaskModel> tasks) {
  if (tasks.isEmpty) return 0.0;
  return completedTasks(tasks) / tasks.length;
}
