import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreDataService {
  FirestoreDataService._();
  static final FirestoreDataService instance = FirestoreDataService._();

  FirebaseFirestore get _db => FirebaseFirestore.instance;

  // Users
  Future<void> saveUserProfile(String uid, Map<String, dynamic> data) {
    return _db.collection('users').doc(uid).set(data, SetOptions(merge: true));
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> userProfileStream(String uid) {
    return _db.collection('users').doc(uid).snapshots();
  }

  // Artwork details
  Future<DocumentReference<Map<String, dynamic>>> addArtwork(Map<String, dynamic> data) {
    return _db.collection('artworks').add({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> artworksStream() {
    return _db.collection('artworks').orderBy('createdAt', descending: true).snapshots();
  }

  // Community requests
  Future<DocumentReference<Map<String, dynamic>>> addRequest(Map<String, dynamic> data) {
    return _db.collection('requests').add({
      ...data,
      'status': data['status'] ?? 'Pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> requestsStream() {
    return _db.collection('requests').orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> updateRequestStatus(String requestId, {required String status, String? reason}) {
    return _db.collection('requests').doc(requestId).update({
      'status': status,
      'reviewReason': reason,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Comments
  Future<DocumentReference<Map<String, dynamic>>> addComment(Map<String, dynamic> data) {
    return _db.collection('comments').add({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> commentsStream({required String targetType, required String targetId}) {
    return _db
        .collection('comments')
        .where('targetType', isEqualTo: targetType)
        .where('targetId', isEqualTo: targetId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Project updates / announcements
  Future<DocumentReference<Map<String, dynamic>>> addProjectUpdate(Map<String, dynamic> data) {
    return _db.collection('project_updates').add({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> projectUpdatesStream() {
    return _db.collection('project_updates').orderBy('createdAt', descending: true).snapshots();
  }
}
