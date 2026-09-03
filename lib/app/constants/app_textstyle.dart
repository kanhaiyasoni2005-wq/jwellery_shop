import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jwellery_shop/app/constants/app_colours.dart';


class AppTextStyles {
  AppTextStyles._();

  static final TextStyle hero = GoogleFonts.playfairDisplay(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static final TextStyle pageTitle = GoogleFonts.playfairDisplay(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static final TextStyle sectionTitle = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final TextStyle productName = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static final TextStyle price = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static final TextStyle category = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
}
// ESSENTIAL MINIMALISM
//         ↓
//      Hero Heading

// New Arrivals
//         ↓
//     Section Heading

// Lab-Grown Diamond
//         ↓
//     Product Name

// $250
//         ↓
//        Price