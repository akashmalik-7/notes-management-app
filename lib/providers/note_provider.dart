import 'package:flutter/material.dart';

import '../models/note_model.dart';
import '../services/firestore_service.dart';

class NoteProvider extends ChangeNotifier {
  final FirestoreService _service = FirestoreService();

  Stream<List<NoteModel>> getNotes(String userId) {
    return _service.getNotes(userId);
  }

  Future<void> addNote(NoteModel note) async {
    await _service.addNote(note);
  }

  Future<void> deleteNote(String noteId) async {
    await _service.deleteNote(noteId);
  }

  Future<void> updateNote(String noteId, Map<String, dynamic> data) async {
    await _service.updateNote(noteId, data);
  }
}
