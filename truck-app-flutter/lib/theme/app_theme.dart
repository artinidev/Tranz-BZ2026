import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color primaryBlue = Color(0xFF003BFF);
  static const Color accentBlue = Color(0xFF1F1FFF);
  static const Color darkBackgroundStart = Color(0xFF050510);
  static const Color darkBackgroundEnd = Color(0xFF000020);
  static const Color textWhite = Colors.white;
  static const Color textGrey = Color(0xFF8888AA);
  static const Color glassBorder = Color(0x33FFFFFF);
  // Neon accent color used throughout the app
  static const Color neonGreen = Color(0xFF39FF14);

  // Text Styles
  static TextStyle get titleLarge => GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textWhite,
      );

  static TextStyle get titleMedium => GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textWhite,
      );

  static TextStyle get bodyLarge => GoogleFonts.inter(
        fontSize: 16,
        color: textGrey,
        height: 1.5,
      );

  static TextStyle get buttonText => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textWhite,
      );

  // Theme Data
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBackgroundStart,
        primaryColor: primaryBlue,
        colorScheme: const ColorScheme.dark(
          primary: primaryBlue,
          secondary: accentBlue,
          surface: Color(0xFF101020),
        ),
        useMaterial3: true,
      );
}
