class TeamMember {
  const TeamMember({
    required this.name,
    required this.role,
    required this.responsibility,
  });

  final String name;
  final String role; // Artist / Volunteer
  final String responsibility;
}

class Project {
  Project({
    required this.id,
    required this.title,
    required this.location,
    required this.artist,
    required this.category,
    required this.status,
    required this.updatedAt,
    this.teamMembers = const [],
  });

  final String id;
  final String title;
  final String location;
  final String artist;
  final String category;
  final String status;
  final DateTime updatedAt;
  final List<TeamMember> teamMembers;
}

class ProjectStatuses {
  static const pending = 'Pending';
  static const approved = 'Approved';
  static const inProgress = 'In Progress';
  static const completed = 'Completed';

  static const all = [pending, approved, inProgress, completed];
}
