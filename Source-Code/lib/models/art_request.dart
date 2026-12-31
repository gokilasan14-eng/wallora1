class ArtRequest {
  ArtRequest({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.imageNames,
    required this.status,
    required this.submittedBy,
    required this.createdAt,
    this.reviewReason,
  });

  final String id;
  final String title;
  final String description;
  final String location;
  final List<String> imageNames;
  final String status;
  final String submittedBy;
  final DateTime createdAt;
  final String? reviewReason;
}
