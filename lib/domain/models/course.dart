class Course {
  final String id;
  final String name;
  final String lecturer;
  final String day;
  final String startTime;
  final String endTime;
  final String room;
  final int credits;

  const Course({
    required this.id,
    required this.name,
    required this.lecturer,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.room,
    required this.credits,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      lecturer: json['lecturer']?.toString() ?? '',
      day: json['day']?.toString() ?? '',
      startTime: json['startTime']?.toString() ?? '',
      endTime: json['endTime']?.toString() ?? '',
      room: json['room']?.toString() ?? '',
      credits: int.tryParse(json['credits']?.toString() ?? '') ?? 0,
    );
  }
}
