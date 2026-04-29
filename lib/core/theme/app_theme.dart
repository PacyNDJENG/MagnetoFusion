// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bgDeep = Color(0xFF080C14);
  static const bgPanel = Color(0xFF0D1526);
  static const bgCard = Color(0xFF111D35);
  static const accentCyan = Color(0xFF00E5FF);
  static const accentGreen = Color(0xFF00FF9C);
  static const accentAmber = Color(0xFFFFB300);
  static const accentRed = Color(0xFFFF3D5A);
  static const textPrimary = Color(0xFFE8F4FF);
  static const textSecondary = Color(0xFF7A9CC0);
  static const textMuted = Color(0xFF3A5A80);
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppTypography {
  static const String fontHud = 'Orbitron';
  static const String fontMono = 'JetBrainsMono';
  static const String fontBody = 'Inter';

  static TextStyle titleLarge = GoogleFonts.orbitron(
    color: AppColors.textPrimary,
    fontSize: 28,
    height: 1.2,
    fontWeight: FontWeight.w700,
  );

  static TextStyle headlineMedium = GoogleFonts.orbitron(
    color: AppColors.textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static TextStyle bodyRegular = GoogleFonts.inter(
    color: AppColors.textSecondary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static TextStyle label = GoogleFonts.inter(
    color: AppColors.textPrimary,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static TextStyle metric = GoogleFonts.jetBrainsMono(
    color: AppColors.textPrimary,
    fontSize: 36,
    fontWeight: FontWeight.w700,
  );
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: AppColors.bgDeep,
      primaryColor: AppColors.accentCyan,
      hintColor: AppColors.textMuted,
      splashColor: AppColors.accentGreen.withValues(alpha: 0.24),
      canvasColor: AppColors.bgPanel,
      cardColor: AppColors.bgCard,
      textTheme: const TextTheme(
        bodyLarge: const TextStyle(color: AppColors.textPrimary),
        bodyMedium: const TextStyle(color: AppColors.textSecondary),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bgPanel,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: GoogleFonts.orbitron(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.bgCard,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.accentCyan,
          textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
