import 'package:material_ui/material_ui.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Text(
            'Activities',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Join workshops, paint days, and community art events.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _FilterChip(label: 'All', selected: true),
              _FilterChip(label: 'Painting'),
              _FilterChip(label: 'Workshop'),
              _FilterChip(label: 'Family'),
            ],
          ),
          const SizedBox(height: 20),
          const _ActivityTile(
            title: 'Mural Painting Day',
            description:
                'Help bring a new mural to life with local artists. All skill levels welcome.',
            location: 'Riverside Community Wall',
            time: 'Sat, Apr 5 · 9:00 AM - 1:00 PM',
            tag: 'Painting',
            spots: '12 spots left',
            icon: Icons.brush_rounded,
            accent: Color(0xFF5B5FEF),
          ),
          const SizedBox(height: 12),
          const _ActivityTile(
            title: 'Kids Chalk Art Jam',
            description:
                'A fun family session where kids create colorful chalk art together.',
            location: 'Central Park Wall',
            time: 'Sun, Apr 6 · 4:00 PM - 6:00 PM',
            tag: 'Family',
            spots: 'Open for all',
            icon: Icons.draw_rounded,
            accent: Color(0xFF2E9B8F),
          ),
          const SizedBox(height: 12),
          const _ActivityTile(
            title: 'Street Art Basics Workshop',
            description:
                'Learn the basics of street art, from sketching ideas to safe wall painting.',
            location: 'Youth Center Canvas',
            time: 'Wed, Apr 9 · 5:30 PM - 7:00 PM',
            tag: 'Workshop',
            spots: '8 spots left',
            icon: Icons.school_rounded,
            accent: Color(0xFFF08C5A),
          ),
          const SizedBox(height: 12),
          const _ActivityTile(
            title: 'Community Wall Clean-Up',
            description:
                'Prep the Harbor Brick Wall for a fresh round of community artwork.',
            location: 'Harbor Brick Wall',
            time: 'Sat, Apr 12 · 8:00 AM - 10:00 AM',
            tag: 'Community',
            spots: 'Volunteers needed',
            icon: Icons.volunteer_activism_rounded,
            accent: Color(0xFF4C8DDA),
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
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: selected ? colors.primary : colors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: selected ? colors.primary : colors.outlineVariant.withOpacity(0.6),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? colors.onPrimary : colors.onSurfaceVariant,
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
  });

  final String title;
  final String description;
  final String location;
  final String time;
  final String tag;
  final String spots;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colors.outlineVariant.withOpacity(0.5)),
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
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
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
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              color: accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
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
              Icon(Icons.group_outlined, size: 16, color: colors.primary),
              const SizedBox(width: 6),
              Text(
                spots,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              FilledButton.tonal(
                onPressed: () {},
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
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 16, color: colors.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }
}
