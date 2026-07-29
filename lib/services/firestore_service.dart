import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/note_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add Note

  Future<void> addNote(NoteModel note) async {
    await _firestore.collection("notes").add(note.toMap());
  }

  // Get Notes Realtime

  Stream<List<NoteModel>> getNotes(String userId) {
    return _firestore
        .collection("notes")
        .where("userId", isEqualTo: userId)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => NoteModel.fromFirestore(doc))
              .toList();
        });
  }

  // Delete Note

  Future<void> deleteNote(String noteId) async {
    await _firestore.collection("notes").doc(noteId).delete();
  }

  // Update Note

  Future<void> updateNote(String noteId, Map<String, dynamic> data) async {
    await _firestore.collection("notes").doc(noteId).update(data);
  }
}
