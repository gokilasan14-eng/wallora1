class AppNotification {
  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final String type; // request, approval, rejection, project
  final DateTime createdAt;
  final bool isRead;
}
