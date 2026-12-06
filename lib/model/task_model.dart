class TaskModel {
  final int id;
  final String title;
  final DateTime date;
  final bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    required this.date,
    this.isCompleted = false,
  });

  TaskModel copyWith({
    int? id,
    String? title,
    DateTime? date,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
