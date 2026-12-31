import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import '../models/user_role.dart';
import '../services/artwork_service.dart';
import '../services/project_service.dart';
import '../services/request_service.dart';
import '../services/role_service.dart';
import '../services/update_service.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import 'gallery_screen.dart';
import 'project_tracking_screen.dart';
import 'request_management_screen.dart';
import 'updates_screen.dart';
import 'user_management_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final role = RoleService.instance.role.value;
    final isAdmin = role.can(AppPermission.manageUsers);

    if (!isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Admin Dashboard')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Admin access only. Switch to Admin role in Profile to manage the community.', textAlign: TextAlign.center, style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.muted)),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Text('Manage Wallora', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
            const SizedBox(height: 6),
            Text('Manage users, artwork submissions, requests, announcements, and project activities.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45)),
            const SizedBox(height: 20),
            ValueListenableBuilder(
              valueListenable: UserService.instance.users,
              builder: (context, users, _) => ValueListenableBuilder(
                valueListenable: ArtworkService.instance.artworks,
                builder: (context, artworks, __) => ValueListenableBuilder(
                  valueListenable: RequestService.instance.requests,
                  builder: (context, requests, ___) => ValueListenableBuilder(
                    valueListenable: UpdateService.instance.posts,
                    builder: (context, posts, ____) => ValueListenableBuilder(
                      valueListenable: ProjectService.instance.projects,
                      builder: (context, projects, _____) {
                        return GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.25,
                          children: [
                            _StatCard(label: 'Users', value: '${users.length}', icon: Icons.people_outline_rounded, color: AppColors.purple),
                            _StatCard(label: 'Artworks', value: '${artworks.length}', icon: Icons.brush_outlined, color: const Color(0xFFE97FA8)),
                            _StatCard(label: 'Requests', value: '${requests.length}', icon: Icons.inbox_outlined, color: const Color(0xFFF0A04B)),
                            _StatCard(label: 'Projects', value: '${projects.length}', icon: Icons.dashboard_customize_outlined, color: const Color(0xFF4FA8D8)),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Management', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
            const SizedBox(height: 12),
            _ManageTile(icon: Icons.people_alt_outlined, title: 'Users', subtitle: 'Manage user roles and access', color: AppColors.purple, onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const UserManagementScreen()))),
            const SizedBox(height: 10),
            _ManageTile(icon: Icons.photo_library_outlined, title: 'Artwork submissions', subtitle: 'Review uploaded artwork and gallery content', color: const Color(0xFFE97FA8), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const GalleryScreen()))),
            const SizedBox(height: 10),
            _ManageTile(icon: Icons.inbox_outlined, title: 'Requests', subtitle: 'Approve or reject art wall requests', color: const Color(0xFFF0A04B), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RequestManagementScreen()))),
            const SizedBox(height: 10),
            _ManageTile(icon: Icons.campaign_outlined, title: 'Announcements', subtitle: 'Publish announcements and updates', color: const Color(0xFF4FA8D8), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const UpdatesScreen()))),
            const SizedBox(height: 10),
            _ManageTile(icon: Icons.timeline_rounded, title: 'Project activities', subtitle: 'Track projects, statuses, and team assignments', color: const Color(0xFF2E9B7A), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProjectTrackingScreen()))),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.icon, required this.color});
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 38, height: 38, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 20)),
        const Spacer(),
        Text(value, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
        Text(label, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
      ]),
    );
  }
}

class _ManageTile extends StatelessWidget {
  const _ManageTile({required this.icon, required this.title, required this.subtitle, required this.color, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
        child: Row(children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
            const SizedBox(height: 2),
            Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
          ])),
          const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
        ]),
      ),
    );
  }
}
