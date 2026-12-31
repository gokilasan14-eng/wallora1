import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'change_password_screen.dart';
import 'role_permissions_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text('App settings', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
          const SizedBox(height: 6),
          Text('Manage your Wallora preferences.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
          const SizedBox(height: 20),
          _Tile(icon: Icons.lock_reset_rounded, title: 'Change password', subtitle: 'Update your password', onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ChangePasswordScreen()))),
          const SizedBox(height: 10),
          _Tile(icon: Icons.admin_panel_settings_outlined, title: 'Roles & permissions', subtitle: 'View and switch your role', onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const RolePermissionsScreen()))),
          const SizedBox(height: 10),
          _Tile(icon: Icons.info_outline_rounded, title: 'About Wallora', subtitle: 'Community art wall management app', onTap: () {
            showAboutDialog(
              context: context,
              applicationName: 'Wallora',
              applicationVersion: '1.0.0',
              applicationLegalese: 'Connect. Create. Collaborate.',
            );
          }),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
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
          Container(width: 46, height: 46, decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: AppColors.purple)),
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
