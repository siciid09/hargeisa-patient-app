import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  // ==========================================================
  // LIGHT THEME
  // ==========================================================

  static ThemeData get light {
    final base = ThemeData.light(
      useMaterial3: true,
    );

    final colorScheme =
        ColorScheme.fromSeed(
      seedColor: AppColors.primaryGreen,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.primaryGreen,
      onPrimary: AppColors.white,

      primaryContainer:
          AppColors.lightGreen,
      onPrimaryContainer:
          AppColors.darkGreen,

      secondary: AppColors.darkGreen,
      onSecondary: AppColors.white,

      secondaryContainer:
          AppColors.successLight,
      onSecondaryContainer:
          AppColors.darkGreen,

      error: AppColors.emergencyRed,
      onError: AppColors.white,

      errorContainer: AppColors.lightRed,
      onErrorContainer: AppColors.darkRed,

      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,

      surfaceContainerLowest:
          AppColors.surface,

      surfaceContainerLow:
          AppColors.surfaceSoft,

      surfaceContainer:
          AppColors.backgroundSoft,

      surfaceContainerHigh:
          AppColors.backgroundMuted,

      outline: AppColors.borderStrong,

      outlineVariant: AppColors.border,
    );

    return base.copyWith(
      // ------------------------------------------------------
      // COLOR
      // ------------------------------------------------------

      colorScheme: colorScheme,

     scaffoldBackgroundColor:
    AppColors.background,

textTheme: ThemeData
    .light()
    .textTheme
    .apply(
  fontFamily: 'Poppins',
),
      appBarTheme:
          const AppBarTheme(
        backgroundColor:
            AppColors.surface,
        foregroundColor:
            AppColors.textPrimary,
        surfaceTintColor:
            AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,

        titleTextStyle:
            AppTextStyles.headingLarge,

        iconTheme:
            IconThemeData(
          color:
              AppColors.textPrimary,
          size: 23,
        ),
      ),

      // ------------------------------------------------------
      // CARD
      // ------------------------------------------------------

      cardTheme:
          CardThemeData(
        color:
            AppColors.surface,
        surfaceTintColor:
            AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(20),

          side:
              const BorderSide(
            color:
                AppColors.border,
          ),
        ),
      ),

      // ------------------------------------------------------
      // INPUT
      // ------------------------------------------------------

      inputDecorationTheme:
          InputDecorationTheme(
        filled: true,

        fillColor:
            AppColors.surface,

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        hintStyle:
            AppTextStyles.bodyMediumSecondary,

        labelStyle:
            AppTextStyles.bodyMediumSecondary,

        floatingLabelStyle:
            const TextStyle(
          color:
              AppColors.primaryGreen,
          fontSize: 11,
          fontWeight:
              FontWeight.w700,
        ),

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide:
              const BorderSide(
            color:
                AppColors.borderStrong,
          ),
        ),

        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide:
              const BorderSide(
            color:
                AppColors.border,
          ),
        ),

        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide:
              const BorderSide(
            color:
                AppColors.primaryGreen,
            width: 1.3,
          ),
        ),

        errorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide:
              const BorderSide(
            color:
                AppColors.emergencyRed,
          ),
        ),

        focusedErrorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide:
              const BorderSide(
            color:
                AppColors.emergencyRed,
            width: 1.3,
          ),
        ),

        errorStyle:
            const TextStyle(
          color:
              AppColors.emergencyRed,
          fontSize: 9,
          fontWeight:
              FontWeight.w600,
        ),
      ),

      // ------------------------------------------------------
      // ELEVATED BUTTON
      // ------------------------------------------------------

      elevatedButtonTheme:
          ElevatedButtonThemeData(
        style:
            ElevatedButton.styleFrom(
          backgroundColor:
              AppColors.primaryGreen,

          foregroundColor:
              AppColors.white,

          disabledBackgroundColor:
              AppColors.backgroundMuted,

          disabledForegroundColor:
              AppColors.textDisabled,

          elevation: 0,

          minimumSize:
              const Size(0, 48),

          padding:
              const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 13,
          ),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              15,
            ),
          ),

          textStyle:
              AppTextStyles.buttonMedium,
        ),
      ),

      // ------------------------------------------------------
      // OUTLINED BUTTON
      // ------------------------------------------------------

      outlinedButtonTheme:
          OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
          foregroundColor:
              AppColors.darkGreen,

          disabledForegroundColor:
              AppColors.textDisabled,

          minimumSize:
              const Size(0, 48),

          padding:
              const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 13,
          ),

          side:
              const BorderSide(
            color:
                AppColors.borderGreen,
          ),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              15,
            ),
          ),

          textStyle:
              AppTextStyles.buttonMedium
                  .copyWith(
            color:
                AppColors.darkGreen,
          ),
        ),
      ),

      // ------------------------------------------------------
      // TEXT BUTTON
      // ------------------------------------------------------

      textButtonTheme:
          TextButtonThemeData(
        style:
            TextButton.styleFrom(
          foregroundColor:
              AppColors.darkGreen,

          padding:
              const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),

          textStyle:
              AppTextStyles.labelLarge,
        ),
      ),

      // ------------------------------------------------------
      // ICON BUTTON
      // ------------------------------------------------------

      iconButtonTheme:
          IconButtonThemeData(
        style:
            IconButton.styleFrom(
          foregroundColor:
              AppColors.textPrimary,

          minimumSize:
              const Size(44, 44),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              14,
            ),
          ),
        ),
      ),

      // ------------------------------------------------------
      // FLOATING ACTION BUTTON
      // ------------------------------------------------------

      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(
        backgroundColor:
            AppColors.primaryGreen,

        foregroundColor:
            AppColors.white,

        elevation: 7,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(
            Radius.circular(18),
          ),
        ),
      ),

      // ------------------------------------------------------
      // NAVIGATION BAR
      // ------------------------------------------------------

      navigationBarTheme:
          NavigationBarThemeData(
        backgroundColor:
            AppColors.surface,

        surfaceTintColor:
            AppColors.surface,

        elevation: 0,

        shadowColor:
            Colors.black,

        height: 78,

        indicatorColor:
            AppColors.successLight,

        labelTextStyle:
            WidgetStateProperty
                .resolveWith(
          (states) {
            final selected =
                states.contains(
              WidgetState.selected,
            );

            return TextStyle(
              color: selected
                  ? AppColors.primaryGreen
                  : AppColors.textSecondary,
              fontSize: 10,
              fontWeight: selected
                  ? FontWeight.w800
                  : FontWeight.w600,
            );
          },
        ),

        iconTheme:
            WidgetStateProperty
                .resolveWith(
          (states) {
            final selected =
                states.contains(
              WidgetState.selected,
            );

            return IconThemeData(
              color: selected
                  ? AppColors.primaryGreen
                  : AppColors.textPrimary,
              size: 23,
            );
          },
        ),
      ),

      // ------------------------------------------------------
      // TAB BAR
      // ------------------------------------------------------

      tabBarTheme:
          TabBarThemeData(
        labelColor:
            AppColors.darkGreen,

        unselectedLabelColor:
            AppColors.textSecondary,

        indicatorColor:
            AppColors.primaryGreen,

        dividerColor:
            AppColors.transparent,

        labelStyle:
            const TextStyle(
          fontSize: 10,
          fontWeight:
              FontWeight.w800,
        ),

        unselectedLabelStyle:
            const TextStyle(
          fontSize: 10,
          fontWeight:
              FontWeight.w600,
        ),
      ),

      // ------------------------------------------------------
      // SWITCH
      // ------------------------------------------------------

      switchTheme:
          SwitchThemeData(
        thumbColor:
            WidgetStateProperty
                .resolveWith(
          (states) {
            if (states.contains(
              WidgetState.selected,
            )) {
              return AppColors.white;
            }

            return AppColors.textMuted;
          },
        ),

        trackColor:
            WidgetStateProperty
                .resolveWith(
          (states) {
            if (states.contains(
              WidgetState.selected,
            )) {
              return AppColors.primaryGreen;
            }

            return AppColors.backgroundMuted;
          },
        ),

        trackOutlineColor:
            WidgetStateProperty
                .resolveWith(
          (states) {
            if (states.contains(
              WidgetState.selected,
            )) {
              return AppColors.primaryGreen;
            }

            return AppColors.borderStrong;
          },
        ),
      ),

      // ------------------------------------------------------
      // CHECKBOX
      // ------------------------------------------------------

      checkboxTheme:
          CheckboxThemeData(
        fillColor:
            WidgetStateProperty
                .resolveWith(
          (states) {
            if (states.contains(
              WidgetState.selected,
            )) {
              return AppColors.primaryGreen;
            }

            return AppColors.surface;
          },
        ),

        checkColor:
            const WidgetStatePropertyAll(
          AppColors.white,
        ),

        side:
            const BorderSide(
          color:
              AppColors.borderStrong,
        ),

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(5),
        ),
      ),

      // ------------------------------------------------------
      // RADIO
      // ------------------------------------------------------

      radioTheme:
          RadioThemeData(
        fillColor:
            WidgetStateProperty
                .resolveWith(
          (states) {
            if (states.contains(
              WidgetState.selected,
            )) {
              return AppColors.primaryGreen;
            }

            return AppColors.textMuted;
          },
        ),
      ),

      // ------------------------------------------------------
      // DIVIDER
      // ------------------------------------------------------

      dividerTheme:
          const DividerThemeData(
        color:
            AppColors.divider,

        thickness: 1,

        space: 1,
      ),

      // ------------------------------------------------------
      // BOTTOM SHEET
      // ------------------------------------------------------

      bottomSheetTheme:
          const BottomSheetThemeData(
        backgroundColor:
            AppColors.surface,

        modalBackgroundColor:
            AppColors.surface,

        surfaceTintColor:
            AppColors.surface,

        elevation: 10,

        showDragHandle: true,

        dragHandleColor:
            AppColors.textMuted,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
      ),

      // ------------------------------------------------------
      // DIALOG
      // ------------------------------------------------------

      dialogTheme:
          DialogThemeData(
        backgroundColor:
            AppColors.surface,

        surfaceTintColor:
            AppColors.surface,

        elevation: 12,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(24),
        ),

        titleTextStyle:
            AppTextStyles.headingMedium,

        contentTextStyle:
            AppTextStyles.bodyMediumSecondary,
      ),

      // ------------------------------------------------------
      // SNACKBAR
      // ------------------------------------------------------

      snackBarTheme:
          SnackBarThemeData(
        behavior:
            SnackBarBehavior.floating,

        backgroundColor:
            AppColors.textPrimary,

        contentTextStyle:
            const TextStyle(
          color: AppColors.white,
          fontSize: 11,
          fontWeight:
              FontWeight.w600,
        ),

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(14),
        ),

        insetPadding:
            const EdgeInsets.all(16),
      ),

      // ------------------------------------------------------
      // PROGRESS
      // ------------------------------------------------------

      progressIndicatorTheme:
          const ProgressIndicatorThemeData(
        color:
            AppColors.primaryGreen,

        linearTrackColor:
            AppColors.backgroundMuted,

        circularTrackColor:
            AppColors.backgroundMuted,
      ),

      // ------------------------------------------------------
      // CHIP
      // ------------------------------------------------------

      chipTheme:
          ChipThemeData(
        backgroundColor:
            AppColors.backgroundSoft,

        selectedColor:
            AppColors.successLight,

        disabledColor:
            AppColors.backgroundMuted,

        labelStyle:
            AppTextStyles.labelMedium,

        secondaryLabelStyle:
            AppTextStyles.labelSmall,

        padding:
            const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 7,
        ),

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(11),
        ),

        side:
            const BorderSide(
          color:
              AppColors.border,
        ),
      ),

      // ------------------------------------------------------
      // LIST TILE
      // ------------------------------------------------------

      listTileTheme:
          const ListTileThemeData(
        contentPadding:
            EdgeInsets.symmetric(
          horizontal: 4,
          vertical: 3,
        ),

        iconColor:
            AppColors.textPrimary,

        textColor:
            AppColors.textPrimary,

        titleTextStyle:
            AppTextStyles.titleMedium,

        subtitleTextStyle:
            AppTextStyles.bodySmallSecondary,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.all(
            Radius.circular(16),
          ),
        ),
      ),

      // ------------------------------------------------------
      // TOOLTIP
      // ------------------------------------------------------

      tooltipTheme:
          TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius:
              BorderRadius.circular(10),
        ),

        textStyle:
            const TextStyle(
          color: AppColors.white,
          fontSize: 10,
          fontWeight:
              FontWeight.w600,
        ),

        padding:
            const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 7,
        ),
      ),

      // ------------------------------------------------------
      // PAGE TRANSITIONS
      // ------------------------------------------------------

      pageTransitionsTheme:
          const PageTransitionsTheme(
        builders: {
          TargetPlatform.android:
              CupertinoPageTransitionsBuilder(),

          TargetPlatform.iOS:
              CupertinoPageTransitionsBuilder(),

          TargetPlatform.windows:
              FadeForwardsPageTransitionsBuilder(),

          TargetPlatform.macOS:
              FadeForwardsPageTransitionsBuilder(),

          TargetPlatform.linux:
              FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}

/// Small helper kept inside the theme system so we can use
/// a strongly-typed green container color in ColorScheme.
extension on AppColors {
  static Color lightGreen() {
    return const Color(0xFFEAF7EF);
  }
}