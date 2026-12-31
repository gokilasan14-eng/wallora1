import 'package:material_ui/material_ui.dart';

import '../models/update_post.dart';
import 'notification_service.dart';

class UpdateService {
  UpdateService._();
  static final UpdateService instance = UpdateService._();

  final ValueNotifier<List<UpdatePost>> posts = ValueNotifier<List<UpdatePost>>([
    UpdatePost(
      id: 'u1',
      title: 'Community Wall Cleanup Day',
      content: 'Join us this Saturday to prepare the Harbor Brick Wall for new artwork. Volunteers are welcome!',
      type: 'Announcement',
      author: 'Admin',
      createdAt: DateTime(2026, 4, 1),
    ),
    UpdatePost(
      id: 'u2',
      title: 'Riverside Mural Progress',
      content: 'The Riverside Mural project has moved to In Progress. Artists can start contributing this week.',
      type: 'Project Update',
      author: 'Admin',
      createdAt: DateTime(2026, 4, 3),
    ),
  ]);

  void addPost({required String title, required String content, required String type, required String author}) {
    final post = UpdatePost(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      type: type,
      author: author,
      createdAt: DateTime.now(),
    );
    posts.value = [post, ...posts.value];
    NotificationService.instance.add(
      title: 'New ',
      message: title,
      type: 'project',
    );
  }
}
