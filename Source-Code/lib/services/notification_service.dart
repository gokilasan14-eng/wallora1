import 'package:material_ui/material_ui.dart';

import '../models/app_notification.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final ValueNotifier<List<AppNotification>> notifications = ValueNotifier<List<AppNotification>>([
    AppNotification(
      id: 'n1',
      title: 'Welcome to Wallora',
      message: 'You will receive updates about requests, approvals, and project progress here.',
      type: 'info',
      createdAt: DateTime(2026, 4, 1),
    ),
  ]);

  int get unreadCount => notifications.value.where((n) => !n.isRead).length;

  void add({required String title, required String message, required String type}) {
    final n = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      type: type,
      createdAt: DateTime.now(),
    );
    notifications.value = [n, ...notifications.value];
  }

  void markAllRead() {
    notifications.value = [
      for (final n in notifications.value)
        AppNotification(id: n.id, title: n.title, message: n.message, type: n.type, createdAt: n.createdAt, isRead: true),
    ];
  }

  void markRead(String id) {
    notifications.value = [
      for (final n in notifications.value)
        if (n.id == id)
          AppNotification(id: n.id, title: n.title, message: n.message, type: n.type, createdAt: n.createdAt, isRead: true)
        else
          n,
    ];
  }
}
