import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseAuth _register_auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Register User
  Future<User?> register(String name, String email, String password) async {
    try {
      UserCredential result = await _register_auth
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = result.user;

      if (user != null) {
        await _firestore.collection("users").doc(user.uid).set({
          "name": name,

          "email": email,

          "createdAt": Timestamp.now(),
        });
      }

      return user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "Registration failed";
    }
  }

  // Login User
  Future<User?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return result.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          throw "No user found with this email";

        case 'wrong-password':
          throw "Incorrect password";

        case 'invalid-email':
          throw "Invalid email address";

        case 'invalid-credential':
          throw "Email or password is incorrect";

        default:
          throw e.message ?? "Login failed";
      }
    }
  }

  // Logout User
  Future<void> logout() async {
    await _auth.signOut();
  }
}
