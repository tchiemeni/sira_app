import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SiraTheme {
  static const Color primary = Color(0xFF0E172A); // Bleu nuit sérieux
  static const Color accent = Color(0xFF10B981);  // Vert confiance
  static const Color background = Color(0xFFF8FAFC);

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      textTheme: GoogleFonts.poppinsTextTheme(), // Police moderne
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}