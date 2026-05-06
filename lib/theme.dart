import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🎨 Color palette — medical dark + cyan accent
  static const Color bg = Color(0xFF0A0E1A);           // Çok koyu lacivert
  static const Color surface = Color(0xFF131929);      // Kart bg
  static const Color surfaceLight = Color(0xFF1E2742); // Hover/elevated
  static const Color accent = Color(0xFF00D4FF);       // Cyan (primary)
  static const Color accent2 = Color(0xFF7C5CFA);      // Purple accent
  static const Color textPrimary = Color(0xFFE8ECFF);
  static const Color textSecondary = Color(0xFF8B92B8);
  static const Color border = Color(0xFF2A3454);

  // Diagnosis colors
  static const Color healthy = Color(0xFF22D8A0);     // Yeşil
  static const Color alzheimer = Color(0xFFFF6B6B);   // Kırmızı
  static const Color parkinson = Color(0xFFFFB547);   // Turuncu

  static Color colorForClass(String cls) {
    switch (cls) {
      case 'Healthy':
        return healthy;
      case 'Alzheimer':
        return alzheimer;
      case 'Parkinson':
        return parkinson;
      default:
        return accent;
    }
  }

  static ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bg,
    primaryColor: accent,
    fontFamily: GoogleFonts.outfit().fontFamily,
    textTheme: TextTheme(
      displayLarge: GoogleFonts.spaceGrotesk(
        color: textPrimary,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.5,
      ),
      headlineMedium: GoogleFonts.spaceGrotesk(
        color: textPrimary,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
      ),
      titleLarge: GoogleFonts.outfit(color: textPrimary, fontWeight: FontWeight.w600),
      bodyLarge: GoogleFonts.outfit(color: textPrimary),
      bodyMedium: GoogleFonts.outfit(color: textSecondary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: accent, width: 1.5),
      ),
      labelStyle: const TextStyle(color: textSecondary),
    ),
  );

  static BoxDecoration glassCard({Color? glow}) => BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            surface.withOpacity(0.85),
            surfaceLight.withOpacity(0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border, width: 1),
        boxShadow: [
          if (glow != null)
            BoxShadow(
              color: glow.withOpacity(0.15),
              blurRadius: 30,
              spreadRadius: -5,
            ),
        ],
      );
}
