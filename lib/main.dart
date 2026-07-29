import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:notes_management_app/core/theme/app_theme.dart';
import 'package:notes_management_app/providers/auth_provider.dart';
import 'package:notes_management_app/providers/note_provider.dart';
import 'package:notes_management_app/providers/quote_provider.dart';
import 'package:notes_management_app/screens/splash/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'AIzaSyDDxyzrrgDM6h5i9Zo6rsBeC4503S6Hxl0',
      appId: '1:1012958955324:android:2a3a0ae415d0213a814039',
      messagingSenderId: '1012958955324',
      projectId: 'notes-management-app-eec6a',
      storageBucket: 'notes-management-app-eec6a.firebasestorage.app',
    ),
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        ChangeNotifierProvider(create: (_) => NoteProvider()),

        ChangeNotifierProvider(create: (_) => QuoteProvider()),
      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Notes Management App",

      theme: AppTheme.lightTheme,

      home: const SplashScreen(),
    );
  }
}
