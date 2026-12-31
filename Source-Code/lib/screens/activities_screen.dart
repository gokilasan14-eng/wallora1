import 'package:material_ui/material_ui.dart';

import '../models/user_role.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          ValueListenableBuilder<UserRole>(
            valueListenable: RoleService.instance.role,
            builder: (context, role, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Activities',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      if (role.can(AppPermission.manageActivities))
                        FilledButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Activity management tools are available for Admins.'), behavior: SnackBarBehavior.floating),
                            );
                          },
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Create'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Join workshops, paint days, and community art events.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    role.can(AppPermission.manageActivities)
                        ? 'Admin access: you can create and manage activities.'
                        : role.can(AppPermission.createPosts)
                            ? 'Artist access: you can join activities and share your art.'
                            : 'Member access: you can explore and join community activities.',
                    style: theme.textTheme.bodySmall?.copyWith(color: AppColors.purple, fontWeight: FontWeight.w600),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(label: 'All', selected: true),
              _FilterChip(label: 'Painting'),
              _FilterChip(label: 'Workshop'),
              _FilterChip(label: 'Family'),
            ],
          ),
          const SizedBox(height: 20),
          const _ActivityTile(
            title: 'Mural Painting Day',
            description: 'Help bring a new mural to life with local artists. All skill levels welcome.',
            location: 'Riverside Community Wall',
            time: 'Sat, Apr 5 · 9:00 AM - 1:00 PM',
            tag: 'Painting',
            spots: '12 spots left',
            icon: Icons.brush_rounded,
            accent: AppColors.purple,
            accentSoft: Color(0xFFF0ECFF),
          ),
          const SizedBox(height: 12),
          const _ActivityTile(
            title: 'Kids Chalk Art Jam',
            description: 'A fun family session where kids create colorful chalk art together.',
            location: 'Central Park Wall',
            time: 'Sun, Apr 6 · 4:00 PM - 6:00 PM',
            tag: 'Family',
            spots: 'Open for all',
            icon: Icons.draw_rounded,
            accent: Color(0xFFE97FA8),
            accentSoft: AppColors.pinkSoft,
          ),
          const SizedBox(height: 12),
          const _ActivityTile(
            title: 'Street Art Basics Workshop',
            description: 'Learn the basics of street art, from sketching ideas to safe wall painting.',
            location: 'Youth Center Canvas',
            time: 'Wed, Apr 9 · 5:30 PM - 7:00 PM',
            tag: 'Workshop',
            spots: '8 spots left',
            icon: Icons.school_rounded,
            accent: Color(0xFF4FA8D8),
            accentSoft: AppColors.blueSoft,
          ),
          const SizedBox(height: 12),
          const _ActivityTile(
            title: 'Community Wall Clean-Up',
            description: 'Prep the Harbor Brick Wall for a fresh round of community artwork.',
            location: 'Harbor Brick Wall',
            time: 'Sat, Apr 12 · 8:00 AM - 10:00 AM',
            tag: 'Community',
            spots: 'Volunteers needed',
            icon: Icons.volunteer_activism_rounded,
            accent: AppColors.purpleDeep,
            accentSoft: AppColors.lavender,
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AppColors.purple : Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: selected ? AppColors.purple : AppColors.line),
        boxShadow: selected
            ? [BoxShadow(color: AppColors.purple.withOpacity(0.18), blurRadius: 10, offset: const Offset(0, 4))]
            : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : AppColors.muted,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.title,
    required this.description,
    required this.location,
    required this.time,
    required this.tag,
    required this.spots,
    required this.icon,
    required this.accent,
    required this.accentSoft,
  });

  final String title;
  final String description;
  final String location;
  final String time;
  final String tag;
  final String spots;
  final IconData icon;
  final Color accent;
  final Color accentSoft;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: accentSoft, borderRadius: BorderRadius.circular(16)),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: accentSoft, borderRadius: BorderRadius.circular(999)),
                          child: Text(tag, style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(description, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted, height: 1.45)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _InfoRow(icon: Icons.location_on_outlined, text: location),
          const SizedBox(height: 8),
          _InfoRow(icon: Icons.schedule_rounded, text: time),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.group_outlined, size: 16, color: accent),
              const SizedBox(width: 6),
              Text(spots, style: theme.textTheme.bodySmall?.copyWith(color: accent, fontWeight: FontWeight.w700)),
              const Spacer(),
              FilledButton.tonal(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: accentSoft,
                  foregroundColor: accent,
                ),
                child: const Text('View'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.muted),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.muted))),
      ],
    );
  }
}
