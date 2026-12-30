class Task {
  final String id;
  final String title;
  final String courseName;
  final String dueDate;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    required this.courseName,
    required this.dueDate,
    this.isDone = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      courseName: json['courseName']?.toString() ?? '',
      dueDate: json['dueDate']?.toString() ?? '',
      isDone: json['isDone'] == true,
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? courseName,
    String? dueDate,
    bool? isDone,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      dueDate: dueDate ?? this.dueDate,
      isDone: isDone ?? this.isDone,
    );
  }
}
