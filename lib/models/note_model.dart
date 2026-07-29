import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String id;
  final String title;
  final String description;
  final String userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  NoteModel({
    required this.id,

    required this.title,

    required this.description,

    required this.userId,

    required this.createdAt,

    required this.updatedAt,
  });

  // Convert Firestore Data to Model

  factory NoteModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    return NoteModel(
      id: doc.id,

      title: data["title"] ?? "",

      description: data["description"] ?? "",

      userId: data["userId"] ?? "",

      createdAt: (data["createdAt"] as Timestamp).toDate(),

      updatedAt: (data["updatedAt"] as Timestamp).toDate(),
    );
  }

  // Convert Model to Firestore

  Map<String, dynamic> toMap() {
    return {
      "title": title,

      "description": description,

      "userId": userId,

      "createdAt": Timestamp.fromDate(createdAt),

      "updatedAt": Timestamp.fromDate(updatedAt),
    };
  }
}
