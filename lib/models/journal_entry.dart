class JournalEntry {
  final int? id;
  final String title;
  final String content;
  final String date;
  final String? imagePath;

  JournalEntry({
    this.id,
    required this.title,
    required this.content,
    required this.date,
    this.imagePath,
  });

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'title': title,
        'content': content,
        'date': date,
        'imagePath': imagePath,
      };

  factory JournalEntry.fromMap(Map<String, dynamic> map) => JournalEntry(
        id: map['id'] as int?,
        title: map['title'] as String,
        content: map['content'] as String,
        date: map['date'] as String,
        imagePath: map['imagePath'] as String?,
      );
}
