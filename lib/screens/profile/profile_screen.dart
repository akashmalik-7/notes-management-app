import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../services/profile_service.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? image;

  bool loading = false;

  final picker = ImagePicker();

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });

      uploadImage();
    }
  }

  Future<void> uploadImage() async {
    setState(() {
      loading = true;
    });

    final user = FirebaseAuth.instance.currentUser;

    if (user != null && image != null) {
      await ProfileService().uploadProfileImage(image!, user.uid);
    }

    setState(() {
      loading = false;
    });
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,

        MaterialPageRoute(builder: (_) => const LoginScreen()),

        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            GestureDetector(
              onTap: pickImage,

              child: CircleAvatar(
                radius: 60,

                backgroundImage: image != null ? FileImage(image!) : null,

                child: image == null
                    ? const Icon(Icons.person, size: 60)
                    : null,
              ),
            ),

            const SizedBox(height: 20),

            Text(user?.email ?? "", style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: logout,

              icon: const Icon(Icons.logout),

              label: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
