class TaskModel {
  final int id;
  final String title;
  final bool isCompleted;

  TaskModel({required this.id, required this.title, this.isCompleted = false});

  TaskModel copyWith({
    int? id,
    String? title,
    DateTime? date,
    required bool isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted,
    );
  }
}

