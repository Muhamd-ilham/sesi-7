class Announcement {
  final String id;
  final String title;
  final String content;
  final String category;
  final String date;
  final String sender;

  const Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.date,
    required this.sender,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Umum',
      date: json['date']?.toString() ?? '',
      sender: json['sender']?.toString() ?? '',
    );
  }
}
