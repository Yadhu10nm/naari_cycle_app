import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryPurple = Color(0xFF7B2D8B);
  static const Color softPurple = Color(0xFF9C4DB8);
  static const Color lightPurple = Color(0xFFE8D5F0);
  static const Color accentPink = Color(0xFFE91E8C);
  static const Color softPink = Color(0xFFF8BBD9);
  static const Color backgroundPink = Color(0xFFFFF0F5);
  static const Color textDark = Color(0xFF2D1B3D);
  static const Color textLight = Colors.grey;

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryPurple,
      scaffoldBackgroundColor: backgroundPink,
      colorScheme: ColorScheme.light(
        primary: primaryPurple,
        secondary: accentPink,
        surface: Colors.white,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(color: textDark, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: textDark, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: textDark),
        bodyMedium: TextStyle(color: textDark),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryPurple),
        titleTextStyle: TextStyle(
          color: textDark,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: Colors.white,
      ),
    );
  }
}
