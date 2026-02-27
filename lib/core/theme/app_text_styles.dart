import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const String _displayFont = 'Josefin Sans';
  static const String _baseFont = 'Poppins';

  // Display Styles — Josefin Sans (large decorative headings)
  static const TextStyle displayLarge = TextStyle(
    fontFamily: _displayFont,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.black,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: _displayFont,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.29,
    color: AppColors.black,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: _displayFont,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.33,
    color: AppColors.black,
  );

  // Headline Styles — Poppins SemiBold/Bold
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: _baseFont,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.4,
    color: AppColors.black,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: _baseFont,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.44,
    color: AppColors.black,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: _baseFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.black,
  );

  // Title Styles — Poppins SemiBold
  static const TextStyle titleLarge = TextStyle(
    fontFamily: _baseFont,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.black,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: _baseFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.57,
    color: AppColors.black,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: _baseFont,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.67,
    color: AppColors.black,
  );

  // Body Styles — Poppins Regular
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _baseFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.black,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _baseFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.57,
    color: AppColors.black,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _baseFont,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.67,
    color: AppColors.black,
  );

  // Label Styles — Poppins Medium
  static const TextStyle labelLarge = TextStyle(
    fontFamily: _baseFont,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.57,
    color: AppColors.black,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: _baseFont,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.67,
    color: AppColors.black,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: _baseFont,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.73,
    color: AppColors.black,
  );
}
