import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jwellery_shop/app/constants/app_colours.dart';



class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // -----------------------------
    // Colors
    // -----------------------------
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.gold,
      brightness: Brightness.light,
      primary: AppColors.primary,
      surface: AppColors.surface,
    ),

    scaffoldBackgroundColor: AppColors.background,

    // -----------------------------
    // Default Font
    // -----------------------------
    textTheme: GoogleFonts.interTextTheme(),

    // -----------------------------
    // AppBar
    // -----------------------------
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,

      titleTextStyle: GoogleFonts.playfairDisplay(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),

      iconTheme: const IconThemeData(
        color: Colors.white,
      ),
    ),

    // -----------------------------
    // Elevated Button
    // -----------------------------
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,

        elevation: 0,

        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 14,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // -----------------------------
    // Outlined Button
    // -----------------------------
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,

        side: const BorderSide(
          color: AppColors.border,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // -----------------------------
    // Input / Search Field
    // -----------------------------
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      hintStyle: GoogleFonts.inter(
        fontSize: 13,
        color: AppColors.textSecondary,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(
          color: AppColors.gold,
          width: 1.5,
        ),
      ),
    ),

    // -----------------------------
    // Card
    // -----------------------------
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: AppColors.border,
        ),
      ),
    ),

    // -----------------------------
    // Bottom Navigation
    // -----------------------------
    // navigationBarTheme: NavigationBarThemeData(
    //   backgroundColor: AppColors.primary,

    //   indicatorColor: Colors.transparent,

    //   selectedIconTheme: const IconThemeData(
    //     color: AppColors.gold,
    //   ),

    //   unselectedIconTheme: const IconThemeData(
    //     color: Color(0xFF999999),
    //   ),

    //   selectedLabelTextStyle: GoogleFonts.inter(
    //     fontSize: 10,
    //     fontWeight: FontWeight.w600,
    //     color: AppColors.gold,
    //   ),

    //   unselectedLabelTextStyle: GoogleFonts.inter(
    //     fontSize: 10,
    //     fontWeight: FontWeight.w500,
    //     color: Color(0xFF999999),
    //   ),
    // ),
  );
}