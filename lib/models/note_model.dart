class NoteModel {
  String title;
  String description;
  DateTime createdAt;
  bool isPinned;

  NoteModel({
    required this.title,
    required this.description,
    required this.createdAt,
    this.isPinned = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'isPinned': isPinned,
    };
  }

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      title: map['title'],
      description: map['description'],
      createdAt: DateTime.parse(map['createdAt']),
      isPinned: map['isPinned'] ?? false,
    );
  }
}
