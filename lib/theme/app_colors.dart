import 'package:flutter/material.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// GLOBAL COLOR SYSTEM
/// ============================================================
///
/// Keep all application colors here.
///
/// Do NOT define random colors inside individual pages.
/// Pages should import AppColors and reuse these values.
///

abstract final class AppColors {
  // ==========================================================
  // BRAND
  // ==========================================================

  /// Main hospital green.
  static const Color primaryGreen = Color(0xFF009E49);

  /// Darker green for headers, gradients and emphasis.
  static const Color darkGreen = Color(0xFF007A38);

  /// Very dark green for special branding areas.
  static const Color deepGreen = Color(0xFF005D2A);

  /// Hospital emergency / brand red.
  static const Color emergencyRed = Color(0xFFD71920);

  /// Dark emergency red.
  static const Color darkRed = Color(0xFFB8141A);

  /// Light emergency background.
  static const Color lightRed = Color(0xFFFFEFF0);

  // ==========================================================
  // BACKGROUNDS
  // ==========================================================

  /// Main application background.
  static const Color background = Color(0xFFF7FAF8);

  /// Secondary soft background.
  static const Color backgroundSoft = Color(0xFFF2F7F4);

  /// Very subtle background.
  static const Color backgroundMuted = Color(0xFFEEF4F0);

  /// Main surface.
  static const Color surface = Color(0xFFFFFFFF);

  /// Slightly tinted surface.
  static const Color surfaceSoft = Color(0xFFFAFCFB);

  // ==========================================================
  // TEXT
  // ==========================================================

  /// Main text.
  static const Color textPrimary = Color(0xFF17212A);

  /// Secondary text.
  static const Color textSecondary = Color(0xFF687780);

  /// Muted text.
  static const Color textMuted = Color(0xFF8B969D);

  /// Disabled text.
  static const Color textDisabled = Color(0xFFB4BDC1);

  /// Text on dark / green surfaces.
  static const Color textOnDark = Color(0xFFFFFFFF);

  /// Subtle white text on dark surfaces.
  static const Color textOnDarkSecondary =
      Color(0xB8FFFFFF);

  // ==========================================================
  // STATE COLORS
  // ==========================================================

  /// Successful / completed state.
  static const Color success = Color(0xFF16A34A);

  /// Light success background.
  static const Color successLight = Color(0xFFEAF8EF);

  /// Warning state.
  static const Color warning = Color(0xFFE57919);

  /// Light warning background.
  static const Color warningLight = Color(0xFFFFF4E8);

  /// Informational state.
  static const Color info = Color(0xFF416FD8);

  /// Light informational background.
  static const Color infoLight = Color(0xFFEEF4FF);

  /// Secondary purple state.
  static const Color purple = Color(0xFF7658D8);

  /// Light purple background.
  static const Color purpleLight = Color(0xFFF2EEFF);

  // ==========================================================
  // BORDERS
  // ==========================================================

  /// Default card border.
  static const Color border = Color(0x0D000000);

  /// Slightly stronger border.
  static const Color borderStrong = Color(0x18000000);

  /// Soft green border.
  static const Color borderGreen = Color(0x1A009E49);

  /// Soft red border.
  static const Color borderRed = Color(0x1AD71920);

  // ==========================================================
  // DIVIDERS
  // ==========================================================

  static const Color divider = Color(0x0D000000);

  static const Color dividerStrong = Color(0x16000000);

  // ==========================================================
  // OVERLAYS
  // ==========================================================

  static const Color overlayDark = Color(0x66000000);

  static const Color overlayLight = Color(0x33000000);

  // ==========================================================
  // SPECIAL
  // ==========================================================

  static const Color transparent = Colors.transparent;

  /// Common white.
  static const Color white = Colors.white;

  /// Common black.
  static const Color black = Colors.black;

  static const Color lightGreen = Color(0xFFEAF7EF);
}