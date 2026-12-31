import 'package:material_ui/material_ui.dart';

import '../models/app_notification.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  IconData _iconFor(String type) {
    switch (type) {
      case 'approval':
        return Icons.check_circle_outline_rounded;
      case 'rejection':
        return Icons.cancel_outlined;
      case 'project':
        return Icons.timeline_rounded;
      case 'request':
        return Icons.inbox_outlined;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  Color _colorFor(String type) {
    switch (type) {
      case 'approval':
        return const Color(0xFF2E9B7A);
      case 'rejection':
        return const Color(0xFFE06A6A);
      case 'project':
        return const Color(0xFF4FA8D8);
      case 'request':
        return const Color(0xFFF0A04B);
      default:
        return AppColors.purple;
    }
  }

  Color _bgFor(String type) {
    switch (type) {
      case 'approval':
        return const Color(0xFFEAF8F1);
      case 'rejection':
        return const Color(0xFFFDECEC);
      case 'project':
        return AppColors.blueSoft;
      case 'request':
        return const Color(0xFFFFF4E8);
      default:
        return const Color(0xFFF0ECFF);
    }
  }

  String _timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final service = NotificationService.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(onPressed: service.markAllRead, child: const Text('Mark all read')),
        ],
      ),
      body: SafeArea(
        child: ValueListenableBuilder<List<AppNotification>>(
          valueListenable: service.notifications,
          builder: (context, items, _) {
            if (items.isEmpty) {
              return Center(child: Text('No notifications yet.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)));
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final n = items[index];
                final color = _colorFor(n.type);
                final bg = _bgFor(n.type);
                return InkWell(
                  onTap: () => service.markRead(n.id),
                  borderRadius: BorderRadius.circular(20),
                  child: Ink(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: n.isRead ? Colors.white : const Color(0xFFFAF8FF),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: n.isRead ? AppColors.line : const Color(0xFFDCD2FF)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(width: 44, height: 44, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)), child: Icon(_iconFor(n.type), color: color)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(child: Text(n.title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink))),
                                  Text(_timeAgo(n.createdAt), style: theme.textTheme.labelSmall?.copyWith(color: AppColors.muted)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(n.message, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, height: 1.45)),
                            ],
                          ),
                        ),
                        if (!n.isRead) ...[
                          const SizedBox(width: 8),
                          Container(width: 8, height: 8, margin: const EdgeInsets.only(top: 6), decoration: const BoxDecoration(color: AppColors.purple, shape: BoxShape.circle)),
                        ],
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
