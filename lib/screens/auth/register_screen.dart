import 'package:flutter/material.dart';
import 'package:notes_management_app/widgets/custom_button.dart';
import 'package:notes_management_app/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  Future<void> registerUser() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    // Check password match

    if (passwordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Passwords do not match")));

      return;
    }

    bool success = await auth.register(
      nameController.text.trim(),

      emailController.text.trim(),

      passwordController.text.trim(),
    );

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account created successfully")),
      );

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.errorMessage ?? "Registration failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const SizedBox(height: 30),

            const Icon(Icons.person_add, size: 80, color: Colors.indigo),

            const SizedBox(height: 30),

            CustomTextField(
              hintText: "Name",

              controller: nameController,

              icon: Icons.lock,

              obscureText: false,
            ),

            const SizedBox(height: 20),

            CustomTextField(
              hintText: "Email",

              controller: emailController,

              icon: Icons.lock,
              

              obscureText: false,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: "Password",

              controller: passwordController,

              icon: Icons.lock,

              obscureText: true,
            ),

            const SizedBox(height: 20),

            CustomTextField(
              hintText: "Password",

              controller: confirmPasswordController,

              icon: Icons.lock,

              obscureText: true,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              height: 50,

              child: CustomButton(
                text: "Register",

                loading: auth.isLoading,

                onPressed: registerUser,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
