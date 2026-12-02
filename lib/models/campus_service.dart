import 'package:cloud_firestore/cloud_firestore.dart';

class CampusService {
  const CampusService({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
    this.createdAt,
  });

  final String id;
  final String title;
  final String description;
  final String iconKey;
  final DateTime? createdAt;

  factory CampusService.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? <String, dynamic>{};
    final timestamp = data['createdAt'];

    return CampusService(
      id: doc.id,
      title: (data['title'] as String?) ?? '',
      description: (data['description'] as String?) ?? '',
      iconKey: (data['icon'] as String?) ?? 'support',
      createdAt: timestamp is Timestamp ? timestamp.toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
    };
  }
}
