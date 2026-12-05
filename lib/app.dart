import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_page.dart';
import 'package:hargeisa_app/nav.dart';
import 'package:hargeisa_app/profile/app_services.dart';

// --- ADDED IMPORTS FOR AUTH ROUTE ---

class HargeisaHospitalApp extends StatelessWidget {
  const HargeisaHospitalApp({super.key});

  // ============================================================
  // BRAND COLORS
  // ============================================================

  static const Color primaryGreen =
      Color(0xFF009E49);

  static const Color darkGreen =
      Color(0xFF007A38);

  static const Color emergencyRed =
      Color(0xFFD71920);

  static const Color background =
      Color(0xFFF7FAF8);

  static const Color darkText =
      Color(0xFF17212A);

  static const Color secondaryText =
      Color(0xFF687780);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ----------------------------------------------------------
      // APP IDENTITY
      // ----------------------------------------------------------

      debugShowCheckedModeBanner: false,

      title: 'Hargeisa Group Hospital',

      // This is used by Android/iOS in some system contexts.
      restorationScopeId:
          'hargeisa_group_hospital',

      // ----------------------------------------------------------
      // THEME
      // ----------------------------------------------------------

      theme: _buildTheme(),

      // ----------------------------------------------------------
      // ROUTING
      // ----------------------------------------------------------

      home: const MainNavigation(),

      // --- ADDED ROUTES TABLE ---
      routes: {
        '/auth': (context) => AuthPage(
              // Inject the global auth service you created in app_services.dart
              authService: AppServices.authService,
              onAuthenticated: () {
                Navigator.of(context).pop();
              },
              onGuest: () {
                Navigator.of(context).pop();
              },
            ),
      },
    );
  }

  ThemeData _buildTheme() {
    final base =
        ThemeData.light(useMaterial3: true);

    return base.copyWith(
      // --------------------------------------------------------
      // COLORS
      // --------------------------------------------------------

      scaffoldBackgroundColor:
          background,

      colorScheme:
          ColorScheme.fromSeed(
        seedColor: primaryGreen,
        brightness: Brightness.light,
      ).copyWith(
        primary: primaryGreen,
        onPrimary: Colors.white,

        secondary: darkGreen,
        onSecondary: Colors.white,

        error: emergencyRed,
        onError: Colors.white,

        surface: Colors.white,
        onSurface: darkText,
      ),

      // --------------------------------------------------------
      // APP BAR
      // --------------------------------------------------------

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: darkText,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: false,

        titleTextStyle: TextStyle(
          color: darkText,
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
      ),

      // --------------------------------------------------------
      // CARD
      // --------------------------------------------------------

      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(20),
        ),
      ),

      // --------------------------------------------------------
      // INPUT FIELDS
      // --------------------------------------------------------

      inputDecorationTheme:
          InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        hintStyle:
            const TextStyle(
          color: secondaryText,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),

        labelStyle:
            const TextStyle(
          color: secondaryText,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.black
                .withValues(alpha: 0.05),
          ),
        ),

        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.black
                .withValues(alpha: 0.05),
          ),
        ),

        focusedBorder:
            const OutlineInputBorder(
          borderRadius:
              BorderRadius.all(
            Radius.circular(16),
          ),
          borderSide:
              BorderSide(
            color: primaryGreen,
            width: 1.4,
          ),
        ),

        errorBorder:
            const OutlineInputBorder(
          borderRadius:
              BorderRadius.all(
            Radius.circular(16),
          ),
          borderSide:
              BorderSide(
            color: emergencyRed,
          ),
        ),

        focusedErrorBorder:
            const OutlineInputBorder(
          borderRadius:
              BorderRadius.all(
            Radius.circular(16),
          ),
          borderSide:
              BorderSide(
            color: emergencyRed,
            width: 1.4,
          ),
        ),
      ),

      // --------------------------------------------------------
      // BUTTONS
      // --------------------------------------------------------

      elevatedButtonTheme:
          ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              primaryGreen,
          foregroundColor:
              Colors.white,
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
                BorderRadius.circular(15),
          ),

          textStyle:
              const TextStyle(
            fontSize: 12,
            fontWeight:
                FontWeight.w800,
          ),
        ),
      ),

      // --------------------------------------------------------
      // OUTLINED BUTTONS
      // --------------------------------------------------------

      outlinedButtonTheme:
          OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
          foregroundColor:
              darkGreen,

          minimumSize:
              const Size(0, 48),

          padding:
              const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 13,
          ),

          side:
              const BorderSide(
            color: Color(0xFFD8E8DF),
          ),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(15),
          ),

          textStyle:
              const TextStyle(
            fontSize: 12,
            fontWeight:
                FontWeight.w800,
          ),
        ),
      ),

      // --------------------------------------------------------
      // TEXT BUTTONS
      // --------------------------------------------------------

      textButtonTheme:
          TextButtonThemeData(
        style:
            TextButton.styleFrom(
          foregroundColor:
              darkGreen,

          textStyle:
              const TextStyle(
            fontSize: 11,
            fontWeight:
                FontWeight.w800,
          ),
        ),
      ),

      // --------------------------------------------------------
      // FLOATING ACTION BUTTON
      // --------------------------------------------------------

      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(
        backgroundColor:
            primaryGreen,
        foregroundColor:
            Colors.white,
        elevation: 6,
      ),

      // --------------------------------------------------------
      // DIVIDER
      // --------------------------------------------------------

      dividerTheme:
          DividerThemeData(
        color: Colors.black
            .withValues(alpha: 0.05),
        thickness: 1,
        space: 1,
      ),

      // --------------------------------------------------------
      // NAVIGATION BAR
      // --------------------------------------------------------

      navigationBarTheme:
          NavigationBarThemeData(
        backgroundColor:
            Colors.white,

        surfaceTintColor:
            Colors.white,

        elevation: 0,

        height: 78,

        indicatorColor:
            const Color(0xFFE4F7EB),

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
                  ? primaryGreen
                  : secondaryText,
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
                  ? primaryGreen
                  : darkText,
              size: 23,
            );
          },
        ),
      ),

      // --------------------------------------------------------
      // BOTTOM SHEETS
      // --------------------------------------------------------

      bottomSheetTheme:
          const BottomSheetThemeData(
        backgroundColor:
            Colors.white,
        surfaceTintColor:
            Colors.white,
        modalBackgroundColor:
            Colors.white,
        showDragHandle: true,
        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
      ),

      // --------------------------------------------------------
      // DIALOGS
      // --------------------------------------------------------

      dialogTheme:
          DialogThemeData(
        backgroundColor:
            Colors.white,
        surfaceTintColor:
            Colors.white,
        elevation: 10,
        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(24),
        ),
        titleTextStyle:
            const TextStyle(
          color: darkText,
          fontSize: 19,
          fontWeight: FontWeight.w900,
        ),
        contentTextStyle:
            const TextStyle(
          color: secondaryText,
          fontSize: 11,
          height: 1.4,
        ),
      ),

      // --------------------------------------------------------
      // SNACKBAR
      // --------------------------------------------------------

      snackBarTheme:
          SnackBarThemeData(
        behavior:
            SnackBarBehavior.floating,

        backgroundColor:
            const Color(0xFF27332D),

        contentTextStyle:
            const TextStyle(
          color: Colors.white,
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

      // --------------------------------------------------------
      // PAGE TRANSITIONS
      // --------------------------------------------------------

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