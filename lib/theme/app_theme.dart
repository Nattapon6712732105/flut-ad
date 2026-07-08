import 'package:flutter/material.dart';

class AppTheme {
  // === Green Palette - Multiple Shades ===
  static const Color primaryGreen = Color(0xFF2E7D32);      // Main green
  static const Color darkGreen = Color(0xFF1B5E20);          // Dark green
  static const Color deepGreen = Color(0xFF004D40);          // Very deep green
  static const Color mediumGreen = Color(0xFF388E3C);        // Medium green
  static const Color lightGreen = Color(0xFF66BB6A);         // Light green
  static const Color paleGreen = Color(0xFFA5D6A7);          // Pale green
  static const Color mintGreen = Color(0xFFC8E6C9);          // Mint green
  static const Color softGreen = Color(0xFFE8F5E9);          // Very soft green bg
  static const Color limeAccent = Color(0xFF7CB342);         // Lime accent
  static const Color emerald = Color(0xFF00897B);            // Emerald/teal green
  static const Color oliveGreen = Color(0xFF558B2F);         // Olive green

  // === Neutral Colors ===
  static const Color darkText = Color(0xFF1A1A2E);
  static const Color mediumText = Color(0xFF4A4A5A);
  static const Color lightText = Color(0xFF8E8E9E);
  static const Color background = Color(0xFFF5F7F5);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE8ECE8);

  // === Accent Colors ===
  static const Color gold = Color(0xFFFFA726);
  static const Color coral = Color(0xFFFF7043);
  static const Color softOrange = Color(0xFFFFF3E0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        primary: primaryGreen,
        secondary: lightGreen,
        surface: background,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: cardWhite,
        foregroundColor: darkText,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: cardWhite,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF0F4F0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}
