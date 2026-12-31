import 'package:material_ui/material_ui.dart';

import '../models/art_request.dart';

class RequestService {
  RequestService._();
  static final RequestService instance = RequestService._();

  final ValueNotifier<List<ArtRequest>> requests = ValueNotifier<List<ArtRequest>>([
    ArtRequest(
      id: 'r1',
      title: 'Riverside Mural Proposal',
      description: 'A nature-themed mural celebrating the local river and community.',
      location: 'Riverside Community Wall',
      imageNames: const ['mural-sketch.jpg'],
      status: 'Pending',
      submittedBy: 'Maya Patel',
      createdAt: DateTime(2026, 4, 1),
    ),
  ]);

  void addRequest({
    required String title,
    required String description,
    required String location,
    required List<String> imageNames,
    required String submittedBy,
  }) {
    final request = ArtRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      location: location,
      imageNames: List<String>.from(imageNames),
      status: 'Pending',
      submittedBy: submittedBy,
      createdAt: DateTime.now(),
    );
    requests.value = [request, ...requests.value];
  }

  void updateStatus(String id, String status, {String? reviewReason}) {
    requests.value = [
      for (final request in requests.value)
        if (request.id == id)
          ArtRequest(
            id: request.id,
            title: request.title,
            description: request.description,
            location: request.location,
            imageNames: request.imageNames,
            status: status,
            submittedBy: request.submittedBy,
            createdAt: request.createdAt,
            reviewReason: reviewReason ?? request.reviewReason,
          )
        else
          request,
    ];
  }
}
