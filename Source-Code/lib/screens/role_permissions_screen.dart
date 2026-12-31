import 'package:material_ui/material_ui.dart';

import '../models/user_role.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class RolePermissionsScreen extends StatefulWidget {
  const RolePermissionsScreen({super.key});

  @override
  State<RolePermissionsScreen> createState() => _RolePermissionsScreenState();
}

class _RolePermissionsScreenState extends State<RolePermissionsScreen> {
  final RoleService _roleService = RoleService.instance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Roles & Permissions')),
      body: SafeArea(
        child: ValueListenableBuilder<UserRole>(
          valueListenable: _roleService.role,
          builder: (context, selectedRole, _) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text(
                  'Choose a role',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Each role has different access to help the Wallora community run smoothly.',
                  style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45),
                ),
                const SizedBox(height: 20),
                for (final role in UserRole.values) ...[
                  _RoleCard(
                    role: role,
                    selected: role == selectedRole,
                    onTap: () => _roleService.setRole(role),
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 16),
                Text(
                  'Permissions for ${selectedRole.label}',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  selectedRole.description,
                  style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
                ),
                const SizedBox(height: 16),
                ...AppPermission.values.map((permission) {
                  final allowed = selectedRole.can(permission);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _PermissionTile(permission: permission, allowed: allowed),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.role, required this.selected, required this.onTap});

  final UserRole role;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? role.tint : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? role.color : AppColors.line,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: selected ? Colors.white.withOpacity(0.8) : role.tint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(role.icon, color: role.color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    role.label,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    role.description,
                    style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(
              selected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
              color: selected ? role.color : AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  const _PermissionTile({required this.permission, required this.allowed});

  final AppPermission permission;
  final bool allowed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = allowed ? AppColors.purple : AppColors.muted;
    final bg = allowed ? const Color(0xFFF0ECFF) : const Color(0xFFF7F6FA);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
            child: Icon(permission.icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  permission.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  permission.description,
                  style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: allowed ? const Color(0xFFEAF8F0) : const Color(0xFFF6F5F8),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              allowed ? 'Allowed' : 'No access',
              style: TextStyle(
                color: allowed ? const Color(0xFF2E9B7A) : AppColors.muted,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
