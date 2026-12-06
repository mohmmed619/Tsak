import 'package:not/model/task_model.dart';

TaskModel? createTask(String title, {required int id}) {
  final cleanTitle = title.trim();
  if (cleanTitle.isEmpty) return null;

  return TaskModel(id: id, title: cleanTitle, date: DateTime.now());
}

List<TaskModel> removeTask(List<TaskModel> tasks, int id) =>
    tasks.where((task) => task.id != id).toList();

List<TaskModel> toggleTaskStatus(List<TaskModel> tasks, int id) =>
    tasks.map((task) {
      if (task.id != id) return task;
      return task.copyWith(isCompleted: !task.isCompleted);
    }).toList();

List<TaskModel> renameTask(List<TaskModel> tasks, int id, String title) {
  final cleanTitle = title.trim();
  if (cleanTitle.isEmpty) return tasks;

  return tasks.map((task) {
    if (task.id != id) return task;
    return task.copyWith(title: cleanTitle);
  }).toList();
}
