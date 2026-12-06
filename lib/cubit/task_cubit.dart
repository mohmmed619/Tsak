import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not/cubit/task_state.dart';
import 'package:not/function/task_functions.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskState(tasks: []));

  int _nextId = 0;

  void addTask(String title) {
    final task = createTask(title, id: _nextId++);
    if (task == null) return;
    emit(TaskState(tasks: [...state.tasks, task]));
  }

  void deleteTask(int id) {
    emit(TaskState(tasks: removeTask(state.tasks, id)));
  }

  void toggleTask(int id) {
    emit(TaskState(tasks: toggleTaskStatus(state.tasks, id)));
  }

  void updateTask(int id, String title) {
    emit(TaskState(tasks: renameTask(state.tasks, id, title)));
  }
}
