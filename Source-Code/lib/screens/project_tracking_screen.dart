import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import '../models/user_role.dart';
import '../services/project_service.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';
import 'project_team_screen.dart';

class ProjectTrackingScreen extends StatefulWidget {
  const ProjectTrackingScreen({super.key});

  @override
  State<ProjectTrackingScreen> createState() => _ProjectTrackingScreenState();
}

class _ProjectTrackingScreenState extends State<ProjectTrackingScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _status = 'All';
  String _category = 'All';
  String _location = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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

    return Scaffold(
      appBar: AppBar(title: const Text('Project Tracking')),
      body: SafeArea(
        child: ValueListenableBuilder<List<Project>>(
          valueListenable: ProjectService.instance.projects,
          builder: (context, projects, _) {
            final categories = ['All', ...{for (final p in projects) p.category}];
            final locations = ['All', ...{for (final p in projects) p.location}];
            final visible = projects.where((p) {
              final q = _query.trim().toLowerCase();
              final matchesQuery = q.isEmpty ||
                  p.title.toLowerCase().contains(q) ||
                  p.location.toLowerCase().contains(q) ||
                  p.category.toLowerCase().contains(q) ||
                  p.artist.toLowerCase().contains(q);
              final matchesStatus = _status == 'All' || p.status == _status;
              final matchesCategory = _category == 'All' || p.category == _category;
              final matchesLocation = _location == 'All' || p.location == _location;
              return matchesQuery && matchesStatus && matchesCategory && matchesLocation;
            }).toList();

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text('Project status tracking', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Search and filter art projects by name, location, category, and status.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search by project name, location, category...',
                    prefixIcon: const Icon(Icons.search_rounded, color: AppColors.purple),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: _FilterDropdown(label: 'Status', value: _status, items: ['All', ...ProjectStatuses.all], onChanged: (v) => setState(() => _status = v))),
                    const SizedBox(width: 10),
                    Expanded(child: _FilterDropdown(label: 'Category', value: categories.contains(_category) ? _category : 'All', items: categories, onChanged: (v) => setState(() => _category = v))),
                  ],
                ),
                const SizedBox(height: 10),
                _FilterDropdown(label: 'Location', value: locations.contains(_location) ? _location : 'All', items: locations, onChanged: (v) => setState(() => _location = v)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _query = '';
                        _status = 'All';
                        _category = 'All';
                        _location = 'All';
                      });
                    },
                    icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                    label: const Text('Clear filters'),
                  ),
                ),
                const SizedBox(height: 8),
                Text('${visible.length} project${visible.length == 1 ? '' : 's'} found', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                for (final project in visible) ...[
                  _ProjectCard(
                    project: project,
                    color: _statusColor(project.status),
                    bg: _statusBg(project.status),
                    icon: _statusIcon(project.status),
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ProjectTeamScreen(projectId: project.id)));
                    },
                    onStatusTap: () => _changeStatus(project),
                  ),
                  const SizedBox(height: 12),
                ],
                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(Icons.search_off_rounded, color: AppColors.muted, size: 40),
                          const SizedBox(height: 10),
                          Text('No projects match your search.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  const _FilterDropdown({required this.label, required this.value, required this.items, required this.onChanged});

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: items.contains(value) ? value : 'All',
      isExpanded: true,
      items: items.map((i) => DropdownMenuItem<String>(value: i, child: Text(i, overflow: TextOverflow.ellipsis))).toList(),
      onChanged: (v) => onChanged(v ?? 'All'),
      decoration: InputDecoration(labelText: label, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10)),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.color, required this.bg, required this.icon, required this.onTap, required this.onStatusTap});

  final Project project;
  final Color color;
  final Color bg;
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback onStatusTap;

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
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _MetaPill(icon: Icons.category_outlined, label: project.category),
                _MetaPill(icon: Icons.person_outline_rounded, label: project.artist),
              ],
            ),
            const SizedBox(height: 10),
                        Row(
              children: [
                Expanded(child: Text(' team member assigned', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted))),
                TextButton(onPressed: onStatusTap, child: const Text('Update status')),
                const SizedBox(width: 4),
                const Text('Team', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700, fontSize: 12)),
                const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.purple),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.purple),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.purpleDeep)),
        ],
      ),
    );
  }
}
