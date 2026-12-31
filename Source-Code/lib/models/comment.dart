class Comment {
  Comment({
    required this.id,
    required this.targetType,
    required this.targetId,
    required this.authorId,
    required this.authorName,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String targetType; // artwork, request, project
  final String targetId;
  final String authorId;
  final String authorName;
  final String message;
  final DateTime createdAt;

  Map<String, dynamic> toMap() => {
        'targetType': targetType,
        'targetId': targetId,
        'authorId': authorId,
        'authorName': authorName,
        'message': message,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Comment.fromMap(String id, Map<String, dynamic> map) {
    return Comment(
      id: id,
      targetType: (map['targetType'] ?? '') as String,
      targetId: (map['targetId'] ?? '') as String,
      authorId: (map['authorId'] ?? '') as String,
      authorName: (map['authorName'] ?? '') as String,
      message: (map['message'] ?? '') as String,
      createdAt: DateTime.tryParse((map['createdAt'] ?? '') as String) ?? DateTime.now(),
    );
  }
}
