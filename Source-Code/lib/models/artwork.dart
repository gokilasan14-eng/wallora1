class Artwork {
  Artwork({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.imageNames,
    required this.artistName,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final List<String> imageNames;
  final String artistName;
  final DateTime createdAt;
}
