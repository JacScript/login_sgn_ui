import 'package:flutter/material.dart';

class HColors {
  HColors._();

  // App Colors
  static const Color primary = Color(0xFF4B68FF);
  static const Color secondary = Color(0xFFFFE24B);
  static const Color accent = Color(0xFFb0c7ff);

  /// Gradient Colors
  static const Gradient linearGradient = LinearGradient(
    colors: [
      Color(0xFF4B68FF),
      Color(0xFFFFE24B),
      Color(0xFFb0c7ff),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  // Background Colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBackground = Color(0xFF3F5FF);

  // Background Container Colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = Colors.white.withOpacity(0.1);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF4b68ff);
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisabled = Color(0xFFC4C4C4); // Fixed: was 0xFFFC4C4C4 (extra F)

  // Border Colors
  static const Color borderPrimary = Color(0xFF9D9D9D); // Fixed: was 0xFFFD9D9D9 (extra F)
  static const Color borderSecondary = Color(0xFFE6E6E6); // Fixed: was 0xFFE6E6E6 (corrected)

  // Error and Validation Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00); // Fixed: was 0xFF57C00 (missing F)
  static const Color info = Color(0xFF1976D2);

  // Neutral Shades
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFEEEEEE);
  static const Color softGrey = Color(0xFF4F4F4F);
  static const Color lightGrey = Color(0xFFF9F9F9); // Fixed: was 0xFFFF9F9F (incorrect - changed to light grey)
  static const Color white = Color(0xFFFFFFFF);
}