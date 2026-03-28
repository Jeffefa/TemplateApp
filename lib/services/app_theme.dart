// services/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF0A0A0A);
  static const Color accent = Color(0xFFE8FF47); // amarelo-limão vibrante
  static const Color surface = Color(0xFF141414);
  static const Color card = Color(0xFF1E1E1E);
  static const Color border = Color(0xFF2A2A2A);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFF888888);

  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: primary,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          surface: surface,
          onPrimary: primary,
          onSurface: textPrimary,
        ),
        textTheme: GoogleFonts.spaceGroteskTextTheme(
          const TextTheme(
            displayLarge: TextStyle(
                color: textPrimary, fontSize: 40, fontWeight: FontWeight.w700),
            titleLarge: TextStyle(
                color: textPrimary, fontSize: 22, fontWeight: FontWeight.w600),
            bodyMedium: TextStyle(color: textSecondary, fontSize: 14),
            labelLarge: TextStyle(
                color: primary, fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: card,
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
            borderSide: const BorderSide(color: accent, width: 2),
          ),
          labelStyle: const TextStyle(color: textSecondary),
          hintStyle: const TextStyle(color: textSecondary),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: primary,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5),
          ),
        ),
      );
}
