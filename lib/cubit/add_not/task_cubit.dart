import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not/cubit/add_not/task_state.dart';
import 'package:not/models/task_model.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskState(tasks: []));

  void addTask(String title) {
    if (title.trim().isEmpty) return;

    final task = TaskModel(
      id: DateTime.now().microsecondsSinceEpoch,
      title: title,
    );

    emit(TaskState(tasks: [...state.tasks, task]));
  }

  void deleteTask(int id) {
    final tasks = state.tasks.where((task) => task.id != id).toList();

    emit(TaskState(tasks: tasks));
  }

  void toggleTask(int id) {
    final tasks = state.tasks.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }

      return task;
    }).toList();

    emit(TaskState(tasks: tasks));
  }
}

