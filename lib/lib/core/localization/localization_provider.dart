import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_localization.dart';
import 'localization_controller.dart';
import 'locale_storage.dart';

/// ============================================================
/// ============================================================

class LocalizationProvider
    extends StatefulWidget {
  final Widget child;

  const LocalizationProvider({
    super.key,
    required this.child,
  });

  // ==========================================================
  // CONTROLLER ACCESS
  // ==========================================================

  static LocalizationController of(
    BuildContext context, {
    bool listen = true,
  }) {
    if (listen) {
      return context.watch<
          LocalizationController>();
    }

    return context.read<
        LocalizationController>();
  }

  static LocalizationController watch(
    BuildContext context,
  ) {
    return context.watch<
        LocalizationController>();
  }

  static LocalizationController read(
    BuildContext context,
  ) {
    return context.read<
        LocalizationController>();
  }

  @override
  State<LocalizationProvider>
      createState() =>
          _LocalizationProviderState();
}

/// ============================================================
/// PROVIDER STATE
/// ============================================================

class _LocalizationProviderState
    extends State<LocalizationProvider> {
  LocalizationController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Create controller exactly once.
    if (_controller != null) {
      return;
    }

    final storage =
        context.read<LocaleStorage>();

    final controller =
        LocalizationController(
      storage: storage,
    );

    _controller = controller;

    // Start loading saved language.
    controller.initialize();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final controller = _controller;

    // --------------------------------------------------------
    // CONTROLLER NOT CREATED YET
    // --------------------------------------------------------

    if (controller == null) {
      return const _LocalizationLoading();
    }

    // --------------------------------------------------------
    // PROVIDE CONTROLLER
    // --------------------------------------------------------

    return ChangeNotifierProvider<
        LocalizationController>.value(
      value: controller,

      child: AnimatedBuilder(
        animation: controller,
        builder: (
          context,
          child,
        ) {
          // --------------------------------------------------
          // WAIT UNTIL TRANSLATIONS ARE READY
          // --------------------------------------------------

          if (!controller.isReady) {
            return const _LocalizationLoading();
          }

          // --------------------------------------------------
          // PROVIDE APP LOCALIZATION
          // --------------------------------------------------
          //
          // This is important because code such as:
          //
          //   context.l10n
          //
          // can resolve AppLocalization directly.
          //

        return AppLocalizationInherited(
  localization: controller.localization,
  child: child!,
);
        },
        child: widget.child,
      ),
    );
  }
}

/// ============================================================
/// ROOT
/// ============================================================

class AppLocalizationRoot
    extends StatefulWidget {
  final Widget child;

  const AppLocalizationRoot({
    super.key,
    required this.child,
  });

  @override
  State<AppLocalizationRoot>
      createState() =>
          _AppLocalizationRootState();
}

/// ============================================================
/// ROOT STATE
/// ============================================================

class _AppLocalizationRootState
    extends State<AppLocalizationRoot> {
  LocaleStorage? _storage;

  @override
  void initState() {
    super.initState();

    _initialize();
  }

  Future<void> _initialize() async {
    try {
      final storage =
          await LocaleStorage.create();

      if (!mounted) {
        return;
      }

      setState(() {
        _storage = storage;
      });
    } catch (_) {
      // Keep loading state instead of throwing
      // during application startup.
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final storage = _storage;

    // --------------------------------------------------------
    // WAIT FOR SHARED PREFERENCES
    // --------------------------------------------------------

    if (storage == null) {
      return const _LocalizationLoading();
    }

    // --------------------------------------------------------
    // PROVIDE STORAGE
    // --------------------------------------------------------

    return Provider<LocaleStorage>.value(
      value: storage,
      child: LocalizationProvider(
        child: widget.child,
      ),
    );
  }
}

/// ============================================================
/// LOADING SCREEN
/// ============================================================

class _LocalizationLoading
    extends StatelessWidget {
  const _LocalizationLoading();

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Material(
      color: Color(0xFFF7FAF8),
      child: ColoredBox(
        color: Color(0xFFF7FAF8),
        child: Center(
          child: SizedBox(
            width: 28,
            height: 28,
            child:
                CircularProgressIndicator(
              strokeWidth: 2.5,
              color: Color(0xFF009E49),
            ),
          ),
        ),
      ),
    );
  }
}