class ChecklistItem {
  final int? id;
  final String placeName;
  final String category;
  bool isDone;

  ChecklistItem({
    this.id,
    required this.placeName,
    required this.category,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'placeName': placeName,
        'category': category,
        'isDone': isDone ? 1 : 0,
      };

  factory ChecklistItem.fromMap(Map<String, dynamic> map) => ChecklistItem(
        id: map['id'] as int?,
        placeName: map['placeName'] as String,
        category: map['category'] as String,
        isDone: (map['isDone'] as int) == 1,
      );
}
