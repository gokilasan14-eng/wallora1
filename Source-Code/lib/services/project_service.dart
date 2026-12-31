import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import 'notification_service.dart';

class ProjectService {
  ProjectService._();
  static final ProjectService instance = ProjectService._();

  final ValueNotifier<List<Project>> projects = ValueNotifier<List<Project>>([
    Project(id: 'p1', title: 'Riverside Mural Proposal', location: 'Riverside Community Wall', artist: 'Maya Patel', category: 'Mural', status: ProjectStatuses.pending, updatedAt: DateTime(2026, 4, 1)),
    Project(id: 'p2', title: 'Youth Center Wall Refresh', location: 'Youth Center Canvas', artist: 'Community Team', category: 'Community Project', status: ProjectStatuses.approved, updatedAt: DateTime(2026, 4, 2)),
    Project(id: 'p3', title: 'Downtown Color Lane', location: 'Downtown Mural Lane', artist: 'Arun Kumar', category: 'Street Art', status: ProjectStatuses.inProgress, updatedAt: DateTime(2026, 4, 3)),
    Project(id: 'p4', title: 'Harbor Brick Art Project', location: 'Harbor Brick Wall', artist: 'Sara Lee', category: 'Mural', status: ProjectStatuses.completed, updatedAt: DateTime(2026, 3, 28)),
  ]);

  void updateStatus(String id, String status) {
    Project? updated;
    projects.value = [
      for (final p in projects.value)
        if (p.id == id)
          (updated = Project(id: p.id, title: p.title, location: p.location, artist: p.artist, category: p.category, status: status, updatedAt: DateTime.now()))
        else
          p,
    ];
    if (updated != null) {
      NotificationService.instance.add(
        title: 'Project update',
        message: '"" status changed to .',
        type: 'project',
      );
    }
  }

  int count(String status) => projects.value.where((p) => p.status == status).length;
}
