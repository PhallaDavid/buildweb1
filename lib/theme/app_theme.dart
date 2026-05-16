import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 1. Color Palette Definitions (EXACTLY AS PROVIDED BY USER)
  static const Color scaffoldBg = Color(0xFFEFEFEF);       // Soft Off-White
  static const Color cardBg = Color(0xFFFFFFFF);           // Canvas Base White
  static const Color primaryDark = Color(0xFF3D404A);      // Dark Charcoal (Text/Pills)
  static const Color primaryAccent = Color(0xFFFA9D3B);    // Accent Orange (Badges/CTA)
  static const Color secondaryMuted = Color(0xFFBFC4C5);   // Cool Platinum (Subtitles/Borders)
  static const Color accentLight = Color(0xFFF3C68F);      // Muted Cream (Active highlights)

  // Minimalist Gradient based on new palette
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryAccent, Color(0xFFFFB347)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: scaffoldBg,
      primaryColor: primaryDark,
      hintColor: secondaryMuted,
      dividerColor: secondaryMuted.withOpacity(0.6),
      colorScheme: const ColorScheme.light(
        primary: primaryAccent,
        surface: cardBg,
        onSurface: primaryDark,
      ),
      
      // Card Theme setup for your vehicle selector cards
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),

      // Text Theme matching the minimalist hierarchy
      textTheme: GoogleFonts.kantumruyProTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: primaryDark,
            letterSpacing: -1.0,
            height: 1.15,
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: primaryDark,
            letterSpacing: -0.3,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: primaryDark,
          ),
          bodySmall: TextStyle(
            fontSize: 13,
            color: secondaryMuted,
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF121212), // Slightly lighter than black for depth
      primaryColor: Colors.white,
      hintColor: secondaryMuted,
      dividerColor: Colors.white10,
      colorScheme: const ColorScheme.dark(
        primary: primaryAccent,
        surface: Color(0xFF1E1E1E), // Elevated surface
        onSurface: Colors.white,
      ),
      textTheme: GoogleFonts.kantumruyProTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -1.0,
            height: 1.15,
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -0.3,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.white,
          ),
          bodySmall: TextStyle(
            fontSize: 13,
            color: Color(0xFF8E8E93),
          ),
        ),
      ),
    );
  }
}
