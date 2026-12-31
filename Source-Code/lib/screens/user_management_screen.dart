import 'package:material_ui/material_ui.dart';

import '../models/app_user.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  Future<void> _changeRole(BuildContext context, AppUser user) async {
    final roles = ['Admin', 'Artist', 'Community Member'];
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Change role', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
            const SizedBox(height: 8),
            Text(user.name, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 12),
            for (final r in roles)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(r),
                trailing: user.role == r ? const Icon(Icons.check_rounded, color: AppColors.purple) : null,
                onTap: () => Navigator.of(context).pop(r),
              ),
          ],
        ),
      ),
    );
    if (selected == null) return;
    UserService.instance.setRole(user.email, selected);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Users')),
      body: SafeArea(
        child: ValueListenableBuilder<List<AppUser>>(
          valueListenable: UserService.instance.users,
          builder: (context, users, _) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text('Users', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Manage user roles and account access.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 18),
                for (final user in users) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
                    child: Row(
                      children: [
                        CircleAvatar(backgroundColor: AppColors.lavender, child: Text(user.name.substring(0, 1), style: const TextStyle(color: AppColors.purple, fontWeight: FontWeight.w800))),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(user.name, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
                            const SizedBox(height: 2),
                            Text(user.email, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                            const SizedBox(height: 6),
                            Row(children: [
                              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(999)), child: Text(user.role, style: const TextStyle(color: AppColors.purple, fontSize: 11, fontWeight: FontWeight.w700))),
                              const SizedBox(width: 8),
                              Text(user.active ? 'Active' : 'Inactive', style: TextStyle(color: user.active ? const Color(0xFF2E9B7A) : AppColors.muted, fontSize: 12, fontWeight: FontWeight.w600)),
                            ]),
                          ]),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'role') _changeRole(context, user);
                            if (value == 'toggle') UserService.instance.toggleActive(user.email);
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(value: 'role', child: Text('Change role')),
                            PopupMenuItem(value: 'toggle', child: Text(user.active ? 'Deactivate' : 'Activate')),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
