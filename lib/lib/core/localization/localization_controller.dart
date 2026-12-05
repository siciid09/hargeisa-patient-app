import 'package:flutter/material.dart';

import 'app_localization.dart';
import 'locale_storage.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LOCALIZATION CONTROLLER
/// ============================================================
///
/// Responsible for:
///
/// - current language
/// - loading translations
/// - changing language
/// - loading saved language
/// - RTL/LTR
///
/// This is the state/controller layer.
///

class LocalizationController
    extends ChangeNotifier {
  final LocaleStorage storage;

  LocalizationController({
    required this.storage,
  });

  // ==========================================================
  // STATE
  // ==========================================================

  Locale _locale =
      const Locale(
    AppLocalization.defaultLanguageCode,
  );

  AppLocalization? _localization;

  bool _isLoading = true;

  String? _errorMessage;

  // ==========================================================
  // GETTERS
  // ==========================================================

  Locale get locale =>
      _locale;

  AppLocalization get localization {
    final value =
        _localization;

    if (value == null) {
      throw StateError(
        'Localization has not finished loading.',
      );
    }

    return value;
  }

  bool get isLoading =>
      _isLoading;

  bool get isReady =>
      _localization != null &&
      !_isLoading;

  String? get errorMessage =>
      _errorMessage;

  String get languageCode =>
      _locale.languageCode;

  bool get isArabic =>
      languageCode == 'ar';

  bool get isRtl =>
      localization.isRtl;

  // ==========================================================
  // LANGUAGE INFO
  // ==========================================================

  String get languageName =>
      localization.languageName;

  String get nativeLanguageName =>
      localization.nativeLanguageName;

  // ==========================================================
  // INITIALIZE
  // ==========================================================

  Future<void> initialize() async {
    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final savedLanguage =
          await storage.getLanguageCode();

      final languageCode =
          AppLocalization
              .normalizeLanguageCode(
        savedLanguage ??
            AppLocalization
                .defaultLanguageCode,
      );

      await _loadLanguage(
        languageCode,
        notify: false,
      );
    } catch (e) {
      _errorMessage =
          'Unable to load language settings.';

      try {
        await _loadLanguage(
          AppLocalization.defaultLanguageCode,
          notify: false,
        );
      } catch (_) {
        // Keep the original error state.
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // CHANGE LANGUAGE
  // ==========================================================

  Future<void> changeLanguage(
    String languageCode,
  ) async {
    final normalized =
        AppLocalization
            .normalizeLanguageCode(
      languageCode,
    );

    if (normalized ==
            _locale.languageCode &&
        _localization != null) {
      return;
    }

    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      await _loadLanguage(
        normalized,
        notify: false,
      );

      await storage.saveLanguageCode(
        normalized,
      );
    } catch (e) {
      _errorMessage =
          'Unable to change language.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // INTERNAL LOAD
  // ==========================================================

  Future<void> _loadLanguage(
    String languageCode, {
    required bool notify,
  }) async {
    final localization =
        await AppLocalization.load(
      languageCode,
    );

    _locale = Locale(
      localization.languageCode,
    );

    _localization =
        localization;

    if (notify) {
      notifyListeners();
    }
  }

  // ==========================================================
  // SET LOCALE
  // ==========================================================

  Future<void> setLocale(
    Locale locale,
  ) async {
    await changeLanguage(
      locale.languageCode,
    );
  }

  // ==========================================================
  // AVAILABLE LANGUAGES
  // ==========================================================

  List<SupportedLanguage>
      get supportedLanguages {
    return const [
      SupportedLanguage(
        code: 'en',
        name: 'English',
        nativeName: 'English',
      ),
      SupportedLanguage(
        code: 'so',
        name: 'Somali',
        nativeName: 'Soomaali',
      ),
      SupportedLanguage(
        code: 'ar',
        name: 'Arabic',
        nativeName: 'العربية',
      ),
    ];
  }
}

/// ============================================================
/// SUPPORTED LANGUAGE
/// ============================================================

class SupportedLanguage {
  final String code;
  final String name;
  final String nativeName;

  const SupportedLanguage({
    required this.code,
    required this.name,
    required this.nativeName,
  });

  bool get isRtl =>
      code == 'ar';
}