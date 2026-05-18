import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized dark theme — deep purple base with vibrant orange accents.
class AppTheme {
  // Brand palette
  static const Color background = Color(0xFF0F0A1F);
  static const Color surface = Color(0xFF1A1232);
  static const Color surfaceElevated = Color(0xFF241A45);
  static const Color primary = Color(0xFF6A3FE0);      // deep purple
  static const Color primaryDeep = Color(0xFF4A2BB5);
  static const Color accent = Color(0xFFFF7A2E);       // orange accent
  static const Color accentSoft = Color(0xFFFFB37A);
  static const Color textPrimary = Color(0xFFF5F1FF);
  static const Color textSecondary = Color(0xFFB5A8D9);
  static const Color success = Color(0xFF3DD68C);
  static const Color danger = Color(0xFFFF5E78);

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: accent,
        surface: surface,
        error: danger,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardTheme(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        labelStyle: const TextStyle(color: textSecondary),
      ),
    );
  }
}
