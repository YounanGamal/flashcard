import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color palette
  static const Color bgDark = Color(0xFF0D0D1A);
  static const Color bgCard = Color(0xFF13132B);
  static const Color surface = Color(0xFF1C1C3A);
  static const Color surfaceLight = Color(0xFF252550);
  static const Color primary = Color(0xFF7C6FFF);
  static const Color primaryLight = Color(0xFF9D94FF);
  static const Color accent = Color(0xFF00D4FF);
  static const Color accentGold = Color(0xFFFFD166);
  static const Color textPrimary = Color(0xFFEEEEFF);
  static const Color textSecondary = Color(0xFF9090BB);
  static const Color divider = Color(0xFF2A2A5A);

  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: accent,
        surface: surface,
      ),
      textTheme: GoogleFonts.outfitTextTheme(
        const TextTheme(
          displayLarge: TextStyle(color: textPrimary),
          displayMedium: TextStyle(color: textPrimary),
          bodyLarge: TextStyle(color: textPrimary),
          bodyMedium: TextStyle(color: textSecondary),
        ),
      ),
    );
  }
}
