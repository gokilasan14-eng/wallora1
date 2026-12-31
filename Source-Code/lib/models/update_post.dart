class UpdatePost {
  UpdatePost({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.author,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String content;
  final String type; // Announcement, Project Update, Important Info
  final String author;
  final DateTime createdAt;
}
