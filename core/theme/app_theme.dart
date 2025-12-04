import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color primaryDark = Color(0xFF0A0E21);
  static const Color secondaryDark = Color(0xFF1A1F38);
  static const Color accentCyan = Color(0xFF00D9FF);
  static const Color accentCyanDark = Color(0xFF00A8CC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFF8D8D8D);
  static const Color lightGrey = Color(0xFFB8B8B8);
  static const Color cardDark = Color(0xFF151A30);
  static const Color success = Color(0xFF00FF88);
  static const Color starYellow = Color(0xFFFFD700);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [accentCyan, accentCyanDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [secondaryDark, cardDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static List<BoxShadow> glowShadow = [
    BoxShadow(
      color: accentCyan.withOpacity(0.3),
      blurRadius: 20,
      spreadRadius: 2,
    ),
  ];

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 15,
      offset: const Offset(0, 10),
    ),
  ];

  // Text Styles
  static TextStyle get headingLarge => GoogleFonts.poppins(
    fontSize: 56,
    fontWeight: FontWeight.bold,
    color: white,
  );

  static TextStyle get headingMedium => GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: white,
  );

  static TextStyle get headingSmall => GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: white,
  );

  static TextStyle get bodyLarge => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: lightGrey,
  );

  static TextStyle get bodyMedium => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: lightGrey,
  );

  static TextStyle get bodySmall => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: grey,
  );

  static TextStyle get buttonText => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: primaryDark,
  );

  static TextStyle get accentText => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: accentCyan,
  );

  // Theme Data
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryDark,
    scaffoldBackgroundColor: primaryDark,
    colorScheme: const ColorScheme.dark(
      primary: accentCyan,
      secondary: accentCyanDark,
      surface: secondaryDark,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      ThemeData.dark().textTheme,
    ),
  );
}