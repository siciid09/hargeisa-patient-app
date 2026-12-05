import 'package:flutter/material.dart';

import 'app_colors.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// GLOBAL TYPOGRAPHY SYSTEM
/// ============================================================
///
/// Use these styles throughout the app instead of creating
/// TextStyle objects repeatedly inside screens.
///
/// Example:
///
/// Text(
///   'Appointments',
///   style: AppTextStyles.headingLarge,
/// )
///

abstract final class AppTextStyles {
  // ==========================================================
  // DISPLAY
  // ==========================================================

  static const TextStyle displayLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 32,
    height: 1.05,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.7,
  );

  static const TextStyle displayMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 27,
    height: 1.08,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.45,
  );

  static const TextStyle displaySmall = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 24,
    height: 1.1,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.25,
  );

  // ==========================================================
  // HEADINGS
  // ==========================================================

  static const TextStyle headingLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 21,
    height: 1.15,
    fontWeight: FontWeight.w900,
  );

  static const TextStyle headingMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 18,
    height: 1.18,
    fontWeight: FontWeight.w900,
  );

  static const TextStyle headingSmall = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    height: 1.2,
    fontWeight: FontWeight.w800,
  );

  // ==========================================================
  // TITLES
  // ==========================================================

  static const TextStyle titleLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 15,
    height: 1.2,
    fontWeight: FontWeight.w900,
  );

  static const TextStyle titleMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 13,
    height: 1.25,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle titleSmall = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 12,
    height: 1.25,
    fontWeight: FontWeight.w800,
  );

  // ==========================================================
  // BODY
  // ==========================================================

  static const TextStyle bodyLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 14,
    height: 1.45,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 12,
    height: 1.4,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodySmall = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
    height: 1.35,
    fontWeight: FontWeight.w500,
  );

  // ==========================================================
  // SECONDARY BODY
  // ==========================================================

  static const TextStyle bodyLargeSecondary = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 14,
    height: 1.45,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMediumSecondary = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 11,
    height: 1.4,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodySmallSecondary = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 9,
    height: 1.35,
    fontWeight: FontWeight.w500,
  );

  // ==========================================================
  // CAPTIONS
  // ==========================================================

  static const TextStyle captionLarge = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 10,
    height: 1.3,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle captionMedium = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 9,
    height: 1.3,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle captionSmall = TextStyle(
    color: AppColors.textMuted,
    fontSize: 8,
    height: 1.25,
    fontWeight: FontWeight.w600,
  );

  // ==========================================================
  // BUTTONS
  // ==========================================================

  static const TextStyle buttonLarge = TextStyle(
    color: Colors.white,
    fontSize: 13,
    height: 1.15,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle buttonMedium = TextStyle(
    color: Colors.white,
    fontSize: 11,
    height: 1.15,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle buttonSmall = TextStyle(
    color: Colors.white,
    fontSize: 9,
    height: 1.15,
    fontWeight: FontWeight.w800,
  );

  // ==========================================================
  // LABELS
  // ==========================================================

  static const TextStyle labelLarge = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 11,
    height: 1.2,
    fontWeight: FontWeight.w800,
  );

  static const TextStyle labelMedium = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 10,
    height: 1.2,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle labelSmall = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 8,
    height: 1.2,
    fontWeight: FontWeight.w700,
  );

  // ==========================================================
  // NAVIGATION
  // ==========================================================

  static const TextStyle navigationLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
  );

  // ==========================================================
  // STATUS
  // ==========================================================

  static const TextStyle status = TextStyle(
    fontSize: 8,
    height: 1.1,
    fontWeight: FontWeight.w800,
  );

  // ==========================================================
  // OVERLINE
  // ==========================================================

  static const TextStyle overline = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 8,
    height: 1.15,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.1,
  );

  static const TextStyle overlineGreen = TextStyle(
    color: AppColors.primaryGreen,
    fontSize: 8,
    height: 1.15,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.2,
  );

  static const TextStyle overlineRed = TextStyle(
    color: AppColors.emergencyRed,
    fontSize: 8,
    height: 1.15,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.2,
  );

  // ==========================================================
  // HERO TEXT
  // ==========================================================

  static const TextStyle heroEyebrow = TextStyle(
    color: Colors.white,
    fontSize: 9,
    height: 1.15,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.7,
  );

  static const TextStyle heroTitle = TextStyle(
    color: Colors.white,
    fontSize: 30,
    height: 1.04,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.4,
  );

  static const TextStyle heroSubtitle = TextStyle(
    color: Colors.white,
    fontSize: 11,
    height: 1.35,
    fontWeight: FontWeight.w500,
  );

  // ==========================================================
  // BRAND WORDMARK
  // ==========================================================

  static const TextStyle brandNameRed = TextStyle(
    color: AppColors.emergencyRed,
    fontSize: 21,
    height: 1,
    fontWeight: FontWeight.w900,
    letterSpacing: 0.2,
  );

  static const TextStyle brandNameGreen = TextStyle(
    color: AppColors.primaryGreen,
    fontSize: 11,
    height: 1,
    fontWeight: FontWeight.w900,
    letterSpacing: 1.45,
  );

  static const TextStyle brandTagline = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 8.5,
    height: 1.2,
    fontWeight: FontWeight.w500,
  );
}