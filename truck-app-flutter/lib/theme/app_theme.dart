import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 2025 Premium Color Palette - Deep Space Blue
  static const Color primaryBlue = Color(0xFF0A84FF);
  static const Color accentBlue = Color(0xFF5E5CE6);
  static const Color lightBlue = Color(0xFF64D2FF);
  static const Color electricBlue = Color(0xFF00D4FF);
  
  // Premium Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A84FF), Color(0xFF5E5CE6)],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5E5CE6), Color(0xFF0A84FF)],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C1C2E), Color(0xFF0F0F1E)],
  );
  
  // Background Colors - Ultra Dark
  static const Color darkBackgroundStart = Color(0xFF000000);
  static const Color darkBackgroundEnd = Color(0xFF0A0A15);
  static const Color cardBackground = Color(0xFF1C1C2E);
  static const Color surfaceColor = Color(0xFF151521);
  static const Color elevatedSurface = Color(0xFF252535);
  
  // Text Colors - High Contrast
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFAAAAAA);
  static const Color textMuted = Color(0xFF666677);
  static const Color textDim = Color(0xFF444455);
  
  // Accent Colors
  static const Color successColor = Color(0xFF0A84FF);
  static const Color warningColor = Color(0xFFFFCC00);
  static const Color errorColor = Color(0xFFFF453A);
  static const Color infoColor = Color(0xFF64D2FF);
  
  // Glass & Blur Effects
  static const Color glassBorder = Color(0x40FFFFFF);
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassHighlight = Color(0x0DFFFFFF);
  
  // Spacing System (8pt grid)
  static const double spacingXXS = 2.0;
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  
  // Border Radius - Smooth & Modern
  static const double radiusXS = 6.0;
  static const double radiusS = 10.0;
  static const double radiusM = 14.0;
  static const double radiusL = 18.0;
  static const double radiusXL = 24.0;
  static const double radiusXXL = 32.0;
  static const double radiusFull = 999.0;
  
  // Button Sizes
  static const double buttonHeightS = 48.0;
  static const double buttonHeightM = 56.0;
  static const double buttonHeightL = 64.0;
  
  // Icon Sizes
  static const double iconS = 20.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;
  
  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  
  // Shadows - Layered & Soft
  static List<BoxShadow> get shadowSM => [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> get shadowMD => [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get shadowLG => [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> get shadowXL => [
    BoxShadow(
      color: Colors.black.withOpacity(0.25),
      blurRadius: 40,
      offset: const Offset(0, 12),
    ),
  ];
  
  static List<BoxShadow> glowShadow(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.3),
      blurRadius: 24,
      spreadRadius: 0,
    ),
  ];
  
  // Typography - Modern & Clean
  static TextStyle get displayLarge => GoogleFonts.poppins(
    fontSize: 48,
    fontWeight: FontWeight.w800,
    color: textWhite,
    height: 1.1,
    letterSpacing: -1.5,
  );
  
  static TextStyle get displayMedium => GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: textWhite,
    height: 1.2,
    letterSpacing: -1.0,
  );
  
  static TextStyle get titleLarge => GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: textWhite,
    height: 1.3,
    letterSpacing: -0.5,
  );

  static TextStyle get titleMedium => GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: textWhite,
    height: 1.3,
  );

  static TextStyle get titleSmall => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textWhite,
    height: 1.4,
  );

  static TextStyle get bodyLarge => GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: textGrey,
    height: 1.6,
  );

  static TextStyle get bodyMedium => GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textGrey,
    height: 1.5,
  );

  static TextStyle get bodySmall => GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textMuted,
    height: 1.5,
  );

  static TextStyle get buttonText => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: textWhite,
    letterSpacing: 0.5,
  );

  static TextStyle get labelText => GoogleFonts.roboto(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: textGrey,
    letterSpacing: 0.3,
  );
  
  static TextStyle get captionText => GoogleFonts.roboto(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: textMuted,
    letterSpacing: 0.5,
  );
  
  static TextStyle get labelSmall => GoogleFonts.poppins(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: textWhite,
    letterSpacing: 1.2,
  );

  // ... (Keep existing button styles and decorations)

  // Theme Data
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackgroundStart,
    primaryColor: primaryBlue,
    colorScheme: const ColorScheme.dark(
      primary: primaryBlue,
      secondary: accentBlue,
      surface: surfaceColor,
      error: errorColor,
      onPrimary: textWhite,
      onSecondary: textWhite,
      onSurface: textWhite,
      onError: textWhite,
    ),
    useMaterial3: true,
    fontFamily: GoogleFonts.roboto().fontFamily,
  );
}
