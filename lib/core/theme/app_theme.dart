import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    // Main App Color
    primarySwatch: Colors.indigo,

    scaffoldBackgroundColor: const Color(0xffF7F8FC),

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      centerTitle: true,

      elevation: 0,

      backgroundColor: Colors.indigo,

      foregroundColor: Colors.white,
    ),

    // Text Field Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,

      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: const BorderSide(color: Colors.indigo, width: 2),
      ),
    ),

    // Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,

        foregroundColor: Colors.white,

        minimumSize: const Size(double.infinity, 50),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 3,

      color: Colors.white,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    // Default Text Theme
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),

      bodyMedium: TextStyle(fontSize: 16),
    ),
  );
}
