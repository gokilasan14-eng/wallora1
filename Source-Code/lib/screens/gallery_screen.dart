import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import '../services/artwork_service.dart';
import '../services/project_service.dart';
import '../theme/app_theme.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _filter = 'All';
  final _filters = const ['All', 'Uploaded Artwork', 'Wall Paintings', 'Community Projects'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Art Gallery')),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: ArtworkService.instance.artworks,
          builder: (context, artworks, _) {
            return ValueListenableBuilder(
              valueListenable: ProjectService.instance.projects,
              builder: (context, projects, __) {
                final completedProjects = projects.where((p) => p.status == ProjectStatuses.completed).toList();
                final wallPaintings = projects.where((p) => p.category == 'Mural' || p.category == 'Street Art').toList();

                final items = <_GalleryItem>[
                  for (final a in artworks)
                    _GalleryItem(
                      title: a.title,
                      subtitle: 'By ${a.artistName}',
                      tag: a.category,
                      type: 'Uploaded Artwork',
                      icon: Icons.brush_rounded,
                      gradient: const [Color(0xFFE6DFFF), Color(0xFFF9E6EF)],
                      accent: AppColors.purple,
                    ),
                  for (final p in wallPaintings)
                    _GalleryItem(
                      title: p.title,
                      subtitle: p.location,
                      tag: p.status,
                      type: 'Wall Paintings',
                      icon: Icons.wallpaper_rounded,
                      gradient: const [Color(0xFFFBE7F0), Color(0xFFE8F5FC)],
                      accent: const Color(0xFFE97FA8),
                    ),
                  for (final p in completedProjects)
                    _GalleryItem(
                      title: p.title,
                      subtitle: p.location,
                      tag: 'Completed',
                      type: 'Community Projects',
                      icon: Icons.auto_awesome_rounded,
                      gradient: const [Color(0xFFE7F5FD), Color(0xFFF0ECFF)],
                      accent: const Color(0xFF4FA8D8),
                    ),
                ];

                final visible = _filter == 'All' ? items : items.where((i) => i.type == _filter).toList();

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    Text('Community art gallery', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                    const SizedBox(height: 6),
                    Text('Explore uploaded artwork, wall paintings, and completed community art projects.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted, height: 1.45)),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final f = _filters[index];
                          final selected = f == _filter;
                          return ChoiceChip(
                            label: Text(f),
                            selected: selected,
                            onSelected: (_) => setState(() => _filter = f),
                            selectedColor: AppColors.purple,
                            labelStyle: TextStyle(color: selected ? Colors.white : AppColors.muted, fontWeight: FontWeight.w700),
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: AppColors.line),
                            showCheckmark: false,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (visible.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Center(child: Text('No items in this gallery view yet.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted))),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: visible.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.78,
                        ),
                        itemBuilder: (context, index) {
                          final item = visible[index];
                          return _GalleryCard(item: item);
                        },
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _GalleryItem {
  const _GalleryItem({required this.title, required this.subtitle, required this.tag, required this.type, required this.icon, required this.gradient, required this.accent});
  final String title;
  final String subtitle;
  final String tag;
  final String type;
  final IconData icon;
  final List<Color> gradient;
  final Color accent;
}

class _GalleryCard extends StatelessWidget {
  const _GalleryCard({required this.item});
  final _GalleryItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.line)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: item.gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Stack(
                children: [
                  Positioned(right: -10, top: -10, child: Icon(item.icon, size: 88, color: item.accent.withOpacity(0.12))),
                  Center(child: Icon(item.icon, size: 42, color: item.accent)),
                  Positioned(
                    left: 10,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.88), borderRadius: BorderRadius.circular(999)),
                      child: Text(item.type, style: TextStyle(color: item.accent, fontSize: 9, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 4),
                Text(item.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: item.accent.withOpacity(0.1), borderRadius: BorderRadius.circular(999)),
                  child: Text(item.tag, style: TextStyle(color: item.accent, fontSize: 10, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
