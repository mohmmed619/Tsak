import 'package:not/models/task_model.dart';

class TaskState {
  final List<TaskModel> tasks;

  TaskState({required List<TaskModel> tasks})
    : tasks = List.unmodifiable(tasks);
}

