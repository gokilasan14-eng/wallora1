import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import '../models/user_role.dart';
import '../services/project_service.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class ProjectTrackingScreen extends StatefulWidget {
  const ProjectTrackingScreen({super.key});

  @override
  State<ProjectTrackingScreen> createState() => _ProjectTrackingScreenState();
}

class _ProjectTrackingScreenState extends State<ProjectTrackingScreen> {
  String _filter = 'All';

  Color _statusColor(String status) {
    switch (status) {
      case ProjectStatuses.approved:
        return const Color(0xFF2E9B7A);
      case ProjectStatuses.inProgress:
        return AppColors.purple;
      case ProjectStatuses.completed:
        return const Color(0xFF4FA8D8);
      default:
        return const Color(0xFFF0A04B);
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case ProjectStatuses.approved:
        return const Color(0xFFEAF8F1);
      case ProjectStatuses.inProgress:
        return const Color(0xFFF0ECFF);
      case ProjectStatuses.completed:
        return AppColors.blueSoft;
      default:
        return const Color(0xFFFFF4E8);
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case ProjectStatuses.approved:
        return Icons.check_circle_outline_rounded;
      case ProjectStatuses.inProgress:
        return Icons.timelapse_rounded;
      case ProjectStatuses.completed:
        return Icons.task_alt_rounded;
      default:
        return Icons.hourglass_top_rounded;
    }
  }

  Future<void> _changeStatus(Project project) async {
    final role = RoleService.instance.role.value;
    if (!role.can(AppPermission.manageActivities) && !role.can(AppPermission.manageWalls)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Only admins can update project status.'), behavior: SnackBarBehavior.floating));
      return;
    }

    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: AppColors.line, borderRadius: BorderRadius.circular(999)))),
              const SizedBox(height: 20),
              Text('Update project status', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 8),
              Text(project.title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
              const SizedBox(height: 12),
              for (final status in ProjectStatuses.all)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(_statusIcon(status), color: _statusColor(status)),
                  title: Text(status, style: const TextStyle(fontWeight: FontWeight.w600)),
                  trailing: project.status == status ? const Icon(Icons.check_rounded, color: AppColors.purple) : null,
                  onTap: () => Navigator.of(context).pop(status),
                ),
            ],
          ),
        );
      },
    );

    if (selected == null) return;
    ProjectService.instance.updateStatus(project.id, selected);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filters = ['All', ...ProjectStatuses.all];

    return Scaffold(
      appBar: AppBar(title: const Text('Project Tracking')),
      body: SafeArea(
        child: ValueListenableBuilder<List<Project>>(
          valueListenable: ProjectService.instance.projects,
          builder: (context, projects, _) {
            final visible = _filter == 'All' ? projects : projects.where((p) => p.status == _filter).toList();
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text('Project status tracking', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Track every art project from request to completion.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final f in filters)
                      ChoiceChip(
                        label: Text(f),
                        selected: _filter == f,
                        onSelected: (_) => setState(() => _filter = f),
                        selectedColor: AppColors.purple,
                        labelStyle: TextStyle(color: _filter == f ? Colors.white : AppColors.muted, fontWeight: FontWeight.w700),
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: AppColors.line),
                        showCheckmark: false,
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                for (final project in visible) ...[
                  _ProjectCard(
                    project: project,
                    color: _statusColor(project.status),
                    bg: _statusBg(project.status),
                    icon: _statusIcon(project.status),
                    onTap: () => _changeStatus(project),
                  ),
                  const SizedBox(height: 12),
                ],
                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Center(child: Text('No projects in this status.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted))),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.color, required this.bg, required this.icon, required this.onTap});

  final Project project;
  final Color color;
  final Color bg;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.line)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(width: 46, height: 46, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(project.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
                      const SizedBox(height: 4),
                      Text(project.location, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                    ],
                  ),
                ),
                Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)), child: Text(project.status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700))),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person_outline_rounded, size: 15, color: AppColors.muted),
                const SizedBox(width: 6),
                Expanded(child: Text(project.artist, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted))),
                const Icon(Icons.update_rounded, size: 15, color: AppColors.purple),
                const SizedBox(width: 4),
                Text('Tap to update', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.purple, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
