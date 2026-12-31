import 'package:material_ui/material_ui.dart';

import '../models/user_role.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';
import 'activities_screen.dart';
import 'edit_profile_screen.dart';
import 'role_permissions_screen.dart';
import 'settings_screen.dart';
import 'walls_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final RoleService _roleService = RoleService.instance;
  String _name = 'Aarav Sharma';
  String _username = '@aarav.creates';
  String _email = 'aarav.sharma@wallora.app';
  String _phone = '+91 98765 43210';
  String _location = 'Riverside, Chennai';

  Future<void> _openEdit() async {
    final result = await Navigator.of(context).push<Map<String, String>>(
      MaterialPageRoute<Map<String, String>>(
        builder: (_) => EditProfileScreen(
          name: _name,
          username: _username,
          email: _email,
          phone: _phone,
          location: _location,
        ),
      ),
    );

    if (result == null) return;
    setState(() {
      _name = result['name'] ?? _name;
      _username = result['username'] ?? _username;
      _email = result['email'] ?? _email;
      _phone = result['phone'] ?? _phone;
      _location = result['location'] ?? _location;
    });
  }

  void _openRoles() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const RolePermissionsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ValueListenableBuilder<UserRole>(
        valueListenable: _roleService.role,
        builder: (context, role, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Profile',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your space in the Wallora community.',
                          style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: _openEdit,
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: 'Edit profile',
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFFF0ECFF),
                      foregroundColor: AppColors.purple,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF3EEFF), Color(0xFFFBEFF5), Color(0xFFEEF8FD)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.line),
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [AppColors.purple, AppColors.pink],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.purple.withOpacity(0.22),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              _initials(_name),
                              style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: GestureDetector(
                            onTap: _openEdit,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.line),
                              ),
                              child: const Icon(Icons.camera_alt_outlined, size: 16, color: AppColors.purple),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(_name, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                    const SizedBox(height: 4),
                    Text(_username, style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.purple, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(color: role.tint, borderRadius: BorderRadius.circular(999)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(role.icon, size: 16, color: role.color),
                          const SizedBox(width: 6),
                          Text(role.label, style: TextStyle(color: role.color, fontWeight: FontWeight.w700, fontSize: 12)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Community art lover helping bring local walls to life.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openEdit,
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text('Edit Profile'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.purple,
                          side: const BorderSide(color: AppColors.line),
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(child: _ProfileStat(label: 'Joined', value: '3', color: AppColors.purple, tint: Color(0xFFF0ECFF))),
                  SizedBox(width: 12),
                  Expanded(child: _ProfileStat(label: 'Contributions', value: '7', color: Color(0xFFE97FA8), tint: AppColors.pinkSoft)),
                  SizedBox(width: 12),
                  Expanded(child: _ProfileStat(label: 'Favorites', value: '4', color: Color(0xFF4FA8D8), tint: AppColors.blueSoft)),
                ],
              ),
              const SizedBox(height: 28),
              Text('Account & access', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 12),
              _ActionTile(
                icon: role.icon,
                title: 'Role & permissions',
                subtitle: '${role.label} • ${role.permissions.length} permissions enabled',
                color: role.color,
                tint: role.tint,
                onTap: _openRoles,
              ),
              const SizedBox(height: 10),
              _ActionTile(
                icon: Icons.lock_reset_rounded,
                title: 'Change password',
                subtitle: 'Update your account password',
                color: AppColors.purple,
                tint: const Color(0xFFF0ECFF),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const ChangePasswordScreen()),
                  );
                },
              ),
              const SizedBox(height: 28),
              Text('Contact details', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 12),
              _InfoTile(icon: Icons.mail_outline_rounded, label: 'Email', value: _email, color: AppColors.purple, tint: const Color(0xFFF0ECFF)),
              const SizedBox(height: 10),
              _InfoTile(icon: Icons.phone_outlined, label: 'Phone', value: _phone, color: const Color(0xFFE97FA8), tint: AppColors.pinkSoft),
              const SizedBox(height: 10),
              _InfoTile(icon: Icons.location_on_outlined, label: 'Location', value: _location, color: const Color(0xFF4FA8D8), tint: AppColors.blueSoft),
              const SizedBox(height: 28),
              Text('Community', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
              const SizedBox(height: 12),
              _ActionTile(icon: Icons.favorite_border_rounded, title: 'Saved walls', subtitle: 'Walls you want to revisit', color: const Color(0xFFE97FA8), tint: AppColors.pinkSoft, onTap: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => Scaffold(appBar: AppBar(title: const Text('Saved Walls')), body: const WallsScreen()))); }),
              const SizedBox(height: 10),
              _ActionTile(icon: Icons.event_available_outlined, title: 'My activities', subtitle: 'Events you joined or plan to attend', color: AppColors.purple, tint: const Color(0xFFF0ECFF), onTap: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => Scaffold(appBar: AppBar(title: const Text('My Activities')), body: const ActivitiesScreen()))); }),
              const SizedBox(height: 10),
              _ActionTile(icon: Icons.groups_outlined, title: 'Community guidelines', subtitle: 'How we create together respectfully', color: const Color(0xFF4FA8D8), tint: AppColors.blueSoft, onTap: () {
                showDialog<void>(context: context, builder: (context) => AlertDialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  title: const Text('Community Guidelines', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)),
                  content: const Text('Be respectful, keep walls welcoming, credit artists, ask before painting over work, and help keep community spaces safe and clean.', style: TextStyle(color: AppColors.muted, height: 1.5)),
                  actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Got it'))],
                ));
              }),
              const SizedBox(height: 10),
              _ActionTile(icon: Icons.settings_outlined, title: 'Settings', subtitle: 'App preferences and notifications', color: AppColors.purpleDeep, tint: AppColors.lavender, onTap: () { Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen())); }),
            ],
          );
        },
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'W';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value, required this.color, required this.tint});
  final String label;
  final String value;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(999)),
            child: Text(value, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: color)),
          ),
          const SizedBox(height: 8),
          Text(label, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.icon, required this.label, required this.value, required this.color, required this.tint});
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
      child: Row(
        children: [
          Container(width: 44, height: 44, decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 2),
                Text(value, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.title, required this.subtitle, required this.color, required this.tint, this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color tint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tile = Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
      child: Row(
        children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)),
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
          const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
        ],
      ),
    );

    if (onTap == null) return tile;
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20), child: tile);
  }
}
