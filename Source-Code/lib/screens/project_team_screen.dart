import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import '../models/user_role.dart';
import '../services/project_service.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class ProjectTeamScreen extends StatefulWidget {
  const ProjectTeamScreen({super.key, required this.projectId});

  final String projectId;

  @override
  State<ProjectTeamScreen> createState() => _ProjectTeamScreenState();
}

class _ProjectTeamScreenState extends State<ProjectTeamScreen> {
  Future<void> _assignMember(Project project) async {
    final role = RoleService.instance.role.value;
    if (!role.can(AppPermission.manageUsers) && !role.can(AppPermission.manageActivities)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Only administrators can assign team members.'), behavior: SnackBarBehavior.floating));
      return;
    }

    final nameController = TextEditingController();
    final responsibilityController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String memberRole = 'Artist';

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: AppColors.line, borderRadius: BorderRadius.circular(999)))),
                      const SizedBox(height: 20),
                      Text('Assign team member', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: nameController,
                        validator: (v) => (v ?? '').trim().length < 2 ? 'Name is required' : null,
                        decoration: const InputDecoration(labelText: 'Name', hintText: 'Team member name', prefixIcon: Icon(Icons.person_outline_rounded)),
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        initialValue: memberRole,
                        items: const [
                          DropdownMenuItem(value: 'Artist', child: Text('Artist')),
                          DropdownMenuItem(value: 'Volunteer', child: Text('Volunteer')),
                        ],
                        onChanged: (v) => setModalState(() => memberRole = v ?? 'Artist'),
                        decoration: const InputDecoration(labelText: 'Role', prefixIcon: Icon(Icons.badge_outlined)),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: responsibilityController,
                        minLines: 2,
                        maxLines: 4,
                        validator: (v) => (v ?? '').trim().length < 5 ? 'Please enter responsibility' : null,
                        decoration: const InputDecoration(labelText: 'Responsibility', hintText: 'Assigned responsibility', alignLabelWithHint: true),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) Navigator.of(context).pop(true);
                          },
                          child: const Text('Assign'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );

    if (saved != true) {
      nameController.dispose();
      responsibilityController.dispose();
      return;
    }

    ProjectService.instance.assignMember(
      project.id,
      TeamMember(name: nameController.text.trim(), role: memberRole, responsibility: responsibilityController.text.trim()),
    );
    nameController.dispose();
    responsibilityController.dispose();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Team member assigned.'), behavior: SnackBarBehavior.floating));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final role = RoleService.instance.role.value;
    final canAssign = role.can(AppPermission.manageUsers) || role.can(AppPermission.manageActivities);

    return Scaffold(
      appBar: AppBar(title: const Text('Project Team')),
      floatingActionButton: canAssign
          ? FloatingActionButton.extended(onPressed: () {
              final project = ProjectService.instance.projects.value.where((p) => p.id == widget.projectId).firstOrNull;
              if (project != null) _assignMember(project);
            }, icon: const Icon(Icons.person_add_alt_1_rounded), label: const Text('Assign'))
          : null,
      body: SafeArea(
        child: ValueListenableBuilder<List<Project>>(
          valueListenable: ProjectService.instance.projects,
          builder: (context, projects, _) {
            final project = projects.where((p) => p.id == widget.projectId).firstOrNull;
            if (project == null) {
              return const Center(child: Text('Project not found.'));
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 90),
              children: [
                Text(project.title, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text(project.location, style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.line)),
                  child: Row(
                    children: [
                      _SummaryPill(label: 'Status', value: project.status),
                      const SizedBox(width: 10),
                      _SummaryPill(label: 'Team', value: '${project.teamMembers.length} members'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('Team members & responsibilities', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Artists and volunteers assigned to this project.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 16),
                if (project.teamMembers.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
                    child: Text('No team members assigned yet.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                  )
                else
                  for (final member in project.teamMembers) ...[
                    _MemberCard(member: member),
                    const SizedBox(height: 12),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  const _SummaryPill({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 15, color: AppColors.ink, fontWeight: FontWeight.w800)),
        ]),
      ),
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.member});
  final TeamMember member;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isArtist = member.role == 'Artist';
    final color = isArtist ? AppColors.purple : const Color(0xFF4FA8D8);
    final bg = isArtist ? const Color(0xFFF0ECFF) : AppColors.blueSoft;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)), child: Icon(isArtist ? Icons.brush_rounded : Icons.volunteer_activism_rounded, color: color)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(member.name, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink))),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)), child: Text(member.role, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700))),
                  ],
                ),
                const SizedBox(height: 6),
                Text(member.responsibility, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
