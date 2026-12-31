import 'package:material_ui/material_ui.dart';

import '../services/notification_service.dart';
import '../services/project_service.dart';
import '../services/request_service.dart';
import '../models/project.dart';
import 'project_tracking_screen.dart';
import '../theme/app_theme.dart';
import 'art_request_form_screen.dart';
import 'request_management_screen.dart';
import 'admin_dashboard_screen.dart';
import 'calendar_screen.dart';
import 'gallery_screen.dart';
import 'notifications_screen.dart';
import 'updates_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onExploreWalls,
    required this.onSeeActivities,
  });

  final VoidCallback onExploreWalls;
  final VoidCallback onSeeActivities;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.purple, AppColors.pink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.palette_rounded, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Wallora', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink, letterSpacing: -0.2)),
                    Text('Community art dashboard', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeaderIconButton(icon: Icons.calendar_month_outlined, tooltip: 'Calendar', onTap: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const CalendarScreen())); }),
              _HeaderIconButton(icon: Icons.campaign_outlined, tooltip: 'Updates', onTap: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const UpdatesScreen())); }),
              ValueListenableBuilder(
                valueListenable: NotificationService.instance.notifications,
                builder: (context, _, __) {
                  final count = NotificationService.instance.unreadCount;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _HeaderIconButton(icon: Icons.notifications_none_rounded, tooltip: 'Notifications', onTap: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NotificationsScreen())); }),
                      if (count > 0)
                        Positioned(
                          right: -2,
                          top: -2,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(color: AppColors.pink, shape: BoxShape.circle),
                            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                            child: Text('', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.purple, Color(0xFFB07BE8), AppColors.pink],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [BoxShadow(color: AppColors.purple.withOpacity(0.22), blurRadius: 24, offset: const Offset(0, 10))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(999)),
                  child: const Text('COMMUNITY OVERVIEW', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.7)),
                ),
                const SizedBox(height: 14),
                const Text('Manage your community\nart projects at a glance.', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800, height: 1.2)),
                const SizedBox(height: 10),
                const Text('Track projects, review requests, and keep your community walls active.', style: TextStyle(color: Color(0xFFFBEFF6), fontSize: 14, height: 1.45)),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton(
                      onPressed: onExploreWalls,
                      style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.purpleDeep),
                      child: const Text('Explore walls'),
                    ),
                    TextButton(onPressed: onSeeActivities, style: TextButton.styleFrom(foregroundColor: Colors.white), child: const Text('See activities')),
                    IconButton(
                      onPressed: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const GalleryScreen())); },
                      icon: const Icon(Icons.photo_library_outlined, color: Colors.white),
                      tooltip: 'Gallery',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 260),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Project summary', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                    const SizedBox(height: 4),
                    Text('Your community art project status', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ArtRequestFormScreen()));
                    },
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Request'),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const AdminDashboardScreen()));
                    },
                    icon: const Icon(Icons.admin_panel_settings_outlined),
                    tooltip: 'Admin',
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          ValueListenableBuilder(
            valueListenable: ProjectService.instance.projects,
            builder: (context, projects, _) {
              final total = projects.length;
              final pending = projects.where((p) => p.status == ProjectStatuses.pending).length;
              final approved = projects.where((p) => p.status == ProjectStatuses.approved).length;
              final completed = projects.where((p) => p.status == ProjectStatuses.completed).length;
              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.0,
                children: [
                  _MetricCard(title: 'Total Art Projects', value: '', icon: Icons.palette_outlined, color: AppColors.purple, tint: const Color(0xFFF0ECFF), note: 'All projects', onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProjectTrackingScreen()))),
                  _MetricCard(title: 'Pending Requests', value: '', icon: Icons.hourglass_top_rounded, color: const Color(0xFFF0A04B), tint: const Color(0xFFFFF4E8), note: 'Needs review', onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProjectTrackingScreen()))),
                  _MetricCard(title: 'Approved Requests', value: '', icon: Icons.check_circle_outline_rounded, color: const Color(0xFF2E9B7A), tint: const Color(0xFFEAF8F1), note: 'Ready to start', onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProjectTrackingScreen()))),
                  _MetricCard(title: 'Completed Projects', value: '', icon: Icons.task_alt_rounded, color: const Color(0xFF4FA8D8), tint: AppColors.blueSoft, note: 'Community wins', onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProjectTrackingScreen()))),
                ],
              );
            },
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(child: Text('Recent requests', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink))),
              TextButton(onPressed: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RequestManagementScreen())); }, child: const Text('View all', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700))),
            ],
          ),
          const SizedBox(height: 8),
          ValueListenableBuilder(
            valueListenable: RequestService.instance.requests,
            builder: (context, requests, _) {
              final items = requests.take(3).toList();
              return Column(
                children: [
                  for (final r in items) ...[
                    _RequestTile(
                      title: r.title,
                      subtitle: 'Submitted by ',
                      status: r.status,
                      statusColor: r.status == 'Approved'
                          ? const Color(0xFF2E9B7A)
                          : r.status == 'Completed'
                              ? const Color(0xFF4FA8D8)
                              : const Color(0xFFF0A04B),
                      statusBg: r.status == 'Approved'
                          ? const Color(0xFFEAF8F1)
                          : r.status == 'Completed'
                              ? AppColors.blueSoft
                              : const Color(0xFFFFF4E8),
                      icon: r.status == 'Completed' ? Icons.auto_awesome_rounded : Icons.brush_rounded,
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon, required this.tooltip, required this.onTap});
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.line)),
      child: IconButton(onPressed: onTap, icon: Icon(icon), color: AppColors.purple, tooltip: tooltip),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.title, required this.value, required this.icon, required this.color, required this.tint, required this.note, this.onTap});

  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final Color tint;
  final String note;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 40, height: 40, decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 20)),
              const Spacer(),
              Icon(Icons.trending_up_rounded, size: 18, color: color.withOpacity(0.7)),
            ],
          ),
          const Spacer(),
          Text(value, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
          const SizedBox(height: 2),
          Text(title, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(note, style: theme.textTheme.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w700)),
        ],
      ),
    );
    if (onTap == null) return card;
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(22), child: card);
  }
}

class _RequestTile extends StatelessWidget {
  const _RequestTile({required this.title, required this.subtitle, required this.status, required this.statusColor, required this.statusBg, required this.icon});

  final String title;
  final String subtitle;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
      child: Row(
        children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: statusColor)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
                const SizedBox(height: 2),
                Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(999)),
            child: Text(status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
