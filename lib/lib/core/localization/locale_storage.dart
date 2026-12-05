import 'package:shared_preferences/shared_preferences.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LOCALE STORAGE
/// ============================================================
///
/// Saves the user's selected language locally.
///
/// The selected language survives app restarts.
///

class LocaleStorage {
  static const String _languageKey =
      'app_language_code';

  final SharedPreferences _preferences;

  LocaleStorage(
    this._preferences,
  );

  /// Create storage from SharedPreferences.
  static Future<LocaleStorage> create() async {
    final preferences =
        await SharedPreferences.getInstance();

    return LocaleStorage(
      preferences,
    );
  }

  // ==========================================================
  // READ
  // ==========================================================

  Future<String?> getLanguageCode() async {
    return _preferences.getString(
      _languageKey,
    );
  }

  // ==========================================================
  // WRITE
  // ==========================================================

  Future<bool> saveLanguageCode(
    String languageCode,
  ) async {
    return _preferences.setString(
      _languageKey,
      languageCode,
    );
  }

  // ==========================================================
  // REMOVE
  // ==========================================================

  Future<bool> clearLanguageCode() async {
    return _preferences.remove(
      _languageKey,
    );
  }
}