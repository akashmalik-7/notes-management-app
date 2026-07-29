import 'package:flutter/material.dart';
import 'package:notes_management_app/widgets/custom_button.dart';
import 'package:notes_management_app/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../home/home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool hidePassword = true;

  Future<void> loginUser() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    bool success = await auth.login(
      emailController.text.trim(),

      passwordController.text.trim(),
    );

    if (success) {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.errorMessage ?? "Login failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,

            children: [
              const Icon(Icons.note_alt, size: 80, color: Colors.indigo),

              const SizedBox(height: 20),

              const Text(
                "Welcome Back",

                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),

              CustomTextField(
                hintText: "Email",

                controller: emailController,

                icon: Icons.email,
                
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: passwordController,

                obscureText: hidePassword,

                decoration: InputDecoration(
                  hintText: "Password",

                  prefixIcon: const Icon(Icons.lock),

                  suffixIcon: IconButton(
                    icon: Icon(
                      hidePassword ? Icons.visibility_off : Icons.visibility,
                    ),

                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  ),

                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,

                height: 50,

                child: CustomButton(
                  text: "Login",

                  loading: auth.isLoading,

                  onPressed: loginUser,
                ),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },

                child: const Text("Create New Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// decoration: InputDecoration(
//                   labelText: "Password",

//                   prefixIcon: const Icon(Icons.lock),

//                   suffixIcon: IconButton(
//                     icon: Icon(
//                       hidePassword ? Icons.visibility_off : Icons.visibility,
//                     ),

//                     onPressed: () {
//                       setState(() {
//                         hidePassword = !hidePassword;
//                       });
//                     },
//                   ),

//                   border: const OutlineInputBorder(),
//                 ),