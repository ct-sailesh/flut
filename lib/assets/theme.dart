import 'package:flutter/material.dart';
import 'package:enterprise_flutter_app/assets/styles.dart';

class AppTheme {
  // Light Palette
  static const Color primaryLight = Color(0xFF1E3A8A); // Royal Blue
  static const Color accentLight = Color(0xFF10B981);  // Emerald Green
  static const Color bgLight = Color(0xFFF8FAFC);      // Slate Light Gray
  static const Color surfaceLight = Colors.white;
  static const Color textMainLight = Color(0xFF0F172A);
  static const Color textMutedLight = Color(0xFF64748B);

  // Dark Palette
  static const Color primaryDark = Color(0xFF3B82F6);  // Rich Blue
  static const Color accentDark = Color(0xFF34D399);   // Teal Accent
  static const Color bgDark = Color(0xFF0F172A);       // Slate Dark Blue
  static const Color surfaceDark = Color(0xFF1E293B);  // Slate Dark Gray
  static const Color textMainDark = Color(0xFFF8FAFC);
  static const Color textMutedDark = Color(0xFF94A3B8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryLight,
      scaffoldBackgroundColor: bgLight,
      colorScheme: const ColorScheme.light(
        primary: primaryLight,
        secondary: accentLight,
        surface: surfaceLight,
      ),
      fontFamily: AppStyles.primaryFont,
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceLight,
        foregroundColor: textMainLight,
        elevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceLight,
        selectedItemColor: primaryLight,
        unselectedItemColor: textMutedLight,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primaryDark,
      scaffoldBackgroundColor: bgDark,
      colorScheme: const ColorScheme.dark(
        primary: primaryDark,
        secondary: accentDark,
        surface: surfaceDark,
      ),
      fontFamily: AppStyles.primaryFont,
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceDark,
        foregroundColor: textMainDark,
        elevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceDark,
        selectedItemColor: primaryDark,
        unselectedItemColor: textMutedDark,
      ),
    );
  }
}
