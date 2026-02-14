import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Colors pulled from your EntryStack Logo
  static const Color primaryTeal = Color(0xFF1CB5B5);
  static const Color deepNavy = Color(0xFF102A43);
  static const Color accentPurple = Color(0xFF645CFF);
  static const Color surfaceDark = Color(0xFF0F172A);
}

class AppTextTheme {
  static TextTheme get customTextTheme => TextTheme(
    // HEADLINES: Syne (Unique & Bold)
    displayLarge: GoogleFonts.syne(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: AppColors.deepNavy,
    ),
    headlineMedium: GoogleFonts.syne(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: AppColors.deepNavy,
    ),

    // SUBTITLES: Syne
    titleLarge: GoogleFonts.syne(fontSize: 18, fontWeight: FontWeight.w600),

    // BODY TEXT: Inter (Clean & Legible)
    bodyLarge: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: Colors.black87,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Colors.black54,
    ),

    // BUTTONS: Inter
    labelLarge: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
  );
}

// Updated Button Theme to match the "Sleek Tech" look
final FilledButtonThemeData customFilledButtonTheme = FilledButtonThemeData(
  style: FilledButton.styleFrom(
    minimumSize: const Size(
      double.infinity,
      56,
    ), // Full width, comfortable height
    elevation: 0,
    backgroundColor: AppColors.primaryTeal,
    foregroundColor: Colors.white,
    disabledBackgroundColor: AppColors.primaryTeal.withAlpha(200),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ), // Softer, modern edges
    textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
  ),
);

final lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  fontFamily: GoogleFonts.inter().fontFamily,
  textTheme: AppTextTheme.customTextTheme,
  filledButtonTheme: customFilledButtonTheme,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primaryTeal,
    primary: AppColors.primaryTeal,
    secondary: AppColors.accentPurple,
    surface: Colors.white,
    onSurface: AppColors.deepNavy,
  ),
);

final darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  fontFamily: GoogleFonts.inter().fontFamily,
  textTheme: AppTextTheme.customTextTheme.apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  ),
  filledButtonTheme: customFilledButtonTheme,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primaryTeal,
    brightness: Brightness.dark,
    primary: AppColors.primaryTeal,
    surface: AppColors.surfaceDark,
    secondary: AppColors.accentPurple,
  ),
);
