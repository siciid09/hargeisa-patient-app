import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';

/// One shared client + storage + AuthService for the public/patient app.
///
/// This is intentionally centralized so Login, Home, Profile and future
/// patient modules all operate on the same authenticated session.
abstract final class AppServices {
  /// Override per build with --dart-define=HMS_API_BASE_URL=... .
  /// Android emulators and physical devices need a host address reachable
  /// from that device; localhost is only the desktop/development default.
  static const String apiBaseUrl = String.fromEnvironment(
    'HMS_API_BASE_URL',
    defaultValue: 'http://localhost:3000/api/v1',
  );

  static final MemoryAuthStorage storage = MemoryAuthStorage();

  static final ApiClient apiClient = ApiClient(
    baseUrl: apiBaseUrl,
    tokenProvider: storage.getAccessToken,
  );

  static final AuthService authService = AuthService(
    apiClient: apiClient,
    storage: storage,
  );
}
