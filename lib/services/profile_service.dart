import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ProfileService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> uploadProfileImage(File image, String uid) async {
    Reference ref = _storage.ref().child("profile_images/$uid.jpg");

    await ref.putFile(image);

    String url = await ref.getDownloadURL();

    await _firestore.collection("users").doc(uid).update({"profileImage": url});

    return url;
  }
}
