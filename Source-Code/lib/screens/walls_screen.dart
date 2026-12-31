import 'package:material_ui/material_ui.dart';

class WallsScreen extends StatelessWidget {
  const WallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final walls = const [
      _WallItem(
        name: 'Riverside Community Wall',
        location: 'Riverside Park',
        description: 'A long riverside wall loved by local painters and families.',
        status: 'Open for art',
        statusColor: Color(0xFF2E9B8F),
        contributors: 18,
      ),
      _WallItem(
        name: 'Downtown Mural Lane',
        location: 'Market Street',
        description: 'A vibrant lane showcasing rotating community murals.',
        status: 'Activity soon',
        statusColor: Color(0xFFF08C5A),
        contributors: 24,
      ),
      _WallItem(
        name: 'Youth Center Canvas',
        location: 'Northside Youth Center',
        description: 'A friendly space for young artists to collaborate.',
        status: 'Open for art',
        statusColor: Color(0xFF2E9B8F),
        contributors: 9,
      ),
      _WallItem(
        name: 'Harbor Brick Wall',
        location: 'Harbor Walk',
        description: 'A seaside brick wall perfect for bold, colorful pieces.',
        status: 'Full',
        statusColor: Color(0xFF8A8FA3),
        contributors: 32,
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Text(
            'Art Walls',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Find a wall and see where the community is creating.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search walls or locations',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: colors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: colors.outlineVariant),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: colors.outlineVariant.withOpacity(0.6)),
              ),
            ),
          ),
          const SizedBox(height: 20),
          for (final wall in walls) ...[
            _WallCard(wall: wall),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _WallItem {
  const _WallItem({
    required this.name,
    required this.location,
    required this.description,
    required this.status,
    required this.statusColor,
    required this.contributors,
  });

  final String name;
  final String location;
  final String description;
  final String status;
  final Color statusColor;
  final int contributors;
}

class _WallCard extends StatelessWidget {
  const _WallCard({required this.wall});

  final _WallItem wall;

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
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primaryContainer, colors.tertiaryContainer],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(Icons.wallpaper_rounded, color: colors.primary, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      wall.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 15, color: colors.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            wall.location,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: wall.statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  wall.status,
                  style: TextStyle(
                    color: wall.statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            wall.description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.groups_outlined, size: 18, color: colors.primary),
              const SizedBox(width: 6),
              Text(
                ' contributors',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                'View details',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 2),
              Icon(Icons.arrow_forward_rounded, size: 16, color: colors.primary),
            ],
          ),
        ],
      ),
    );
  }
}
