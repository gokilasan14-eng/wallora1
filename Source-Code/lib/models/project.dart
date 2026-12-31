class Project {
  Project({
    required this.id,
    required this.title,
    required this.location,
    required this.artist,
    required this.category,
    required this.status,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String location;
  final String artist;
  final String category;
  final String status;
  final DateTime updatedAt;
}

class ProjectStatuses {
  static const pending = 'Pending';
  static const approved = 'Approved';
  static const inProgress = 'In Progress';
  static const completed = 'Completed';

  static const all = [pending, approved, inProgress, completed];
}
