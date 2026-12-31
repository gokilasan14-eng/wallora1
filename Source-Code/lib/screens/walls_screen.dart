import 'package:material_ui/material_ui.dart';

import '../models/user_role.dart';
import '../services/role_service.dart';
import '../theme/app_theme.dart';
import 'upload_artwork_screen.dart';

class WallsScreen extends StatelessWidget {
  const WallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final walls = const [
      _WallItem(
        name: 'Riverside Community Wall',
        location: 'Riverside Park',
        description: 'A long riverside wall loved by local painters and families.',
        status: 'Open for art',
        statusColor: AppColors.purple,
        statusBg: Color(0xFFF0ECFF),
        contributors: 18,
        gradient: [Color(0xFFE6DFFF), Color(0xFFF9E6EF)],
      ),
      _WallItem(
        name: 'Downtown Mural Lane',
        location: 'Market Street',
        description: 'A vibrant lane showcasing rotating community murals.',
        status: 'Activity soon',
        statusColor: Color(0xFFD86C95),
        statusBg: AppColors.pinkSoft,
        contributors: 24,
        gradient: [Color(0xFFFBE7F0), Color(0xFFE8F5FC)],
      ),
      _WallItem(
        name: 'Youth Center Canvas',
        location: 'Northside Youth Center',
        description: 'A friendly space for young artists to collaborate and learn.',
        status: 'Open for art',
        statusColor: Color(0xFF4FA8D8),
        statusBg: AppColors.blueSoft,
        contributors: 9,
        gradient: [Color(0xFFE7F5FD), Color(0xFFF0ECFF)],
      ),
      _WallItem(
        name: 'Harbor Brick Wall',
        location: 'Harbor Walk',
        description: 'A seaside brick wall perfect for bold, colorful pieces.',
        status: 'Full',
        statusColor: AppColors.muted,
        statusBg: Color(0xFFF3F1F7),
        contributors: 32,
        gradient: [Color(0xFFF1EDF7), Color(0xFFEAF7FD)],
      ),
    ];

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
                          'Art Walls',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      if (role.can(AppPermission.manageWalls))
                        FilledButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Wall management tools are available for Admins.'), behavior: SnackBarBehavior.floating),
                            );
                          },
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Add wall'),
                        )
                      else if (role.can(AppPermission.createPosts))
                        FilledButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const UploadArtworkScreen()));
                          },
                          icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                          label: const Text('Upload art'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Find a wall and see where the community is creating.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
                  ),
                  if (!role.can(AppPermission.manageWalls)) ...[
                    const SizedBox(height: 10),
                    Text(
                      role.can(AppPermission.createPosts)
                          ? 'As an , you can share artwork on open walls.'
                          : 'As a , you can explore and follow community walls.',
                      style: theme.textTheme.bodySmall?.copyWith(color: AppColors.purple, fontWeight: FontWeight.w600),
                    ),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search walls or locations',
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.purple),
              suffixIcon: Container(
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.lavender,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.tune_rounded, color: AppColors.purple, size: 20),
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
    required this.statusBg,
    required this.contributors,
    required this.gradient,
  });

  final String name;
  final String location;
  final String description;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final int contributors;
  final List<Color> gradient;
}

class _WallCard extends StatelessWidget {
  const _WallCard({required this.wall});
  final _WallItem wall;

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
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: wall.gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.wallpaper_rounded, color: AppColors.purple, size: 28),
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
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 15, color: AppColors.muted),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            wall.location,
                            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted),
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
                  color: wall.statusBg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  wall.status,
                  style: TextStyle(color: wall.statusColor, fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            wall.description,
            style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(999)),
                child: Row(
                  children: [
                    const Icon(Icons.groups_outlined, size: 16, color: AppColors.purple),
                    const SizedBox(width: 6),
                    Text(
                      '${wall.contributors} contributors',
                      style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600, color: AppColors.purpleDeep),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              const Text('View details', style: TextStyle(color: AppColors.purple, fontWeight: FontWeight.w700, fontSize: 13)),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.purple),
            ],
          ),
        ],
      ),
    );
  }
}
