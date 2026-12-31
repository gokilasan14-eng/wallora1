import 'package:material_ui/material_ui.dart';

import '../models/update_post.dart';
import '../models/user_role.dart';
import '../services/role_service.dart';
import '../services/update_service.dart';
import '../theme/app_theme.dart';

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  Color _typeColor(String type) {
    switch (type) {
      case 'Project Update':
        return const Color(0xFF4FA8D8);
      case 'Important Info':
        return const Color(0xFFE97FA8);
      default:
        return AppColors.purple;
    }
  }

  Color _typeBg(String type) {
    switch (type) {
      case 'Project Update':
        return AppColors.blueSoft;
      case 'Important Info':
        return AppColors.pinkSoft;
      default:
        return const Color(0xFFF0ECFF);
    }
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'Project Update':
        return Icons.timeline_rounded;
      case 'Important Info':
        return Icons.priority_high_rounded;
      default:
        return Icons.campaign_rounded;
    }
  }

  Future<void> _publish() async {
    final role = RoleService.instance.role.value;
    if (!role.can(AppPermission.manageActivities)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Only administrators can publish updates.'), behavior: SnackBarBehavior.floating));
      return;
    }

    final titleController = TextEditingController();
    final contentController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String type = 'Announcement';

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
                      Text('Publish update', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        initialValue: type,
                        items: const [
                          DropdownMenuItem(value: 'Announcement', child: Text('Announcement')),
                          DropdownMenuItem(value: 'Project Update', child: Text('Project Update')),
                          DropdownMenuItem(value: 'Important Info', child: Text('Important Info')),
                        ],
                        onChanged: (v) => setModalState(() => type = v ?? 'Announcement'),
                        decoration: const InputDecoration(labelText: 'Type', prefixIcon: Icon(Icons.category_outlined)),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: titleController,
                        validator: (v) => (v ?? '').trim().length < 4 ? 'Title is required' : null,
                        decoration: const InputDecoration(labelText: 'Title', hintText: 'Update title'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: contentController,
                        minLines: 4,
                        maxLines: 6,
                        validator: (v) => (v ?? '').trim().length < 10 ? 'Please add more details' : null,
                        decoration: const InputDecoration(labelText: 'Content', hintText: 'Write the announcement or update...', alignLabelWithHint: true),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) Navigator.of(context).pop(true);
                          },
                          child: const Text('Publish'),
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
      titleController.dispose();
      contentController.dispose();
      return;
    }

    UpdateService.instance.addPost(
      title: titleController.text.trim(),
      content: contentController.text.trim(),
      type: type,
      author: role.label,
    );
    titleController.dispose();
    contentController.dispose();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Update published.'), behavior: SnackBarBehavior.floating));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final role = RoleService.instance.role.value;
    final canPublish = role.can(AppPermission.manageActivities);

    return Scaffold(
      appBar: AppBar(title: const Text('Updates')),
      floatingActionButton: canPublish
          ? FloatingActionButton.extended(onPressed: _publish, icon: const Icon(Icons.add_rounded), label: const Text('Publish'))
          : null,
      body: SafeArea(
        child: ValueListenableBuilder<List<UpdatePost>>(
          valueListenable: UpdateService.instance.posts,
          builder: (context, posts, _) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 90),
              children: [
                Text('Community updates', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Announcements, project updates, and important information from the Wallora team.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45)),
                const SizedBox(height: 20),
                for (final post in posts) ...[
                  _UpdateCard(post: post, color: _typeColor(post.type), bg: _typeBg(post.type), icon: _typeIcon(post.type)),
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

class _UpdateCard extends StatelessWidget {
  const _UpdateCard({required this.post, required this.color, required this.bg, required this.icon});

  final UpdatePost post;
  final Color color;
  final Color bg;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 44, height: 44, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)),
              const SizedBox(width: 12),
              Expanded(child: Text(post.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink))),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)), child: Text(post.type, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700))),
            ],
          ),
          const SizedBox(height: 12),
          Text(post.content, style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.5)),
          const SizedBox(height: 12),
          Text('Posted by ${post.author}', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.purple, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
