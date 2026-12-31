import 'package:material_ui/material_ui.dart';

import '../models/artwork.dart';

class ArtworkService {
  ArtworkService._();
  static final ArtworkService instance = ArtworkService._();

  final ValueNotifier<List<Artwork>> artworks = ValueNotifier<List<Artwork>>([
    Artwork(
      id: 'a1',
      title: 'River Colors',
      category: 'Mural',
      description: 'A colorful mural inspired by the riverside community.',
      imageNames: const ['river-colors.jpg'],
      artistName: 'Aarav Sharma',
      createdAt: DateTime(2026, 4, 2),
    ),
  ]);

  void addArtwork({
    required String title,
    required String category,
    required String description,
    required List<String> imageNames,
    required String artistName,
  }) {
    final artwork = Artwork(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: category,
      description: description,
      imageNames: List<String>.from(imageNames),
      artistName: artistName,
      createdAt: DateTime.now(),
    );
    artworks.value = [artwork, ...artworks.value];
  }
}
