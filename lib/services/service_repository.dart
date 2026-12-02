import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/campus_service.dart';

class ServiceRepository {
  ServiceRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('services');

  Stream<List<CampusService>> watchServices() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(CampusService.fromFirestore)
              .toList(growable: false),
        );
  }

  Future<void> addService({
    required String title,
    required String description,
    required String iconKey,
  }) {
    return _collection.add({
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required String iconKey,
  }) {
    return _collection.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
    });
  }

  Future<void> deleteService(String id) {
    return _collection.doc(id).delete();
  }
}
