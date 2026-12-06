import 'package:flutter/foundation.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/secure_auth_storage.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';

/// One shared client + storage + AuthService for the patient app.
///
/// This is intentionally centralized so Login, Home, Profile and future
/// patient modules all operate on the same authenticated session.
abstract final class AppServices {
  /// The hospital system address, set when the app is built:
  ///   flutter build apk --dart-define=HMS_API_BASE_URL=https://<hospital address>/api/v1
  /// A release build must use https; it refuses to start otherwise.
  static const String _configuredBaseUrl = String.fromEnvironment('HMS_API_BASE_URL');

  /// Debug builds without an address use the test server on this computer
  /// (the Android emulator reaches it as 10.0.2.2).
  static String get apiBaseUrl {
    if (_configuredBaseUrl.isNotEmpty) return _configuredBaseUrl;
    if (kReleaseMode) return '';
    return defaultTargetPlatform == TargetPlatform.android
        ? 'http://10.0.2.2:3000/api/v1'
        : 'http://localhost:3000/api/v1';
  }

  /// True when this build may talk to the server: https in release builds.
  static bool get addressIsSafe => isSafeAddress(apiBaseUrl, release: kReleaseMode);

  static bool isSafeAddress(String url, {required bool release}) {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty) return false;
    if (uri.scheme == 'https') return true;
    return !release && uri.scheme == 'http';
  }

  static final AuthStorage storage = SecureAuthStorage();

  static final ApiClient apiClient = ApiClient(
    baseUrl: apiBaseUrl,
    tokenProvider: storage.getAccessToken,
  );

  static final AuthService authService = AuthService(
    apiClient: apiClient,
    storage: storage,
  );
}
