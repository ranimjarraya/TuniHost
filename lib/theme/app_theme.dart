import 'package:flutter/material.dart';

class AppTheme {
  // TuniHost brand colors
  static const Color primaryBlue = Color(0xFF0C689B);
  static const Color seaBlue = Color(0xFF0A7CBA);
  static const Color cyan = Color(0xFF01B4EE);
  static const Color sunOrange = Color(0xFFF9A51F);

  // App background colors
  static const Color background = Color(0xFFF5F8FA);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF183247);
  static const Color textGrey = Color(0xFF718096);

  // Main application theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: background,

    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: primaryBlue,
      secondary: sunOrange,
      surface: white,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: white,
      foregroundColor: textDark,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    cardTheme: CardThemeData(
      color: white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
