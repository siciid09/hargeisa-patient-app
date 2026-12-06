import 'dart:convert';

import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';

import 'auth_state.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// AUTHENTICATION SERVICE
/// ============================================================
///
/// Handles:
///
/// - Login
/// - Registration
/// - Logout
/// - Session restore
/// - Token access
/// - Current patient information
///
/// Local storage is intentionally kept behind an interface so
/// we can choose secure storage later without rewriting this
/// service.
///
/// The service does NOT own UI/navigation.
///

class AuthService {
  final ApiClient apiClient;
  final AuthStorage storage;

  AuthState _state =
      const AuthState.unauthenticated();

  final List<void Function(AuthState)> _listeners =
      [];

  AuthService({
    required this.apiClient,
    required this.storage,
  });

  // ==========================================================
  // CURRENT STATE
  // ==========================================================

  AuthState get state => _state;

  bool get isAuthenticated =>
      _state.isAuthenticated;

  String? get accessToken =>
      _state.accessToken;

  String? get patientId =>
      _state.patientId;

  String? get userId =>
      _state.userId;

  String? get organizationId =>
      _state.organizationId;

  String? get facilityId =>
      _state.facilityId;

  // ==========================================================
  // LISTENERS
  // ==========================================================

  void addListener(
    void Function(AuthState) listener,
  ) {
    if (!_listeners.contains(listener)) {
      _listeners.add(listener);
    }

    listener(_state);
  }

  void removeListener(
    void Function(AuthState) listener,
  ) {
    _listeners.remove(listener);
  }

  void _setState(
    AuthState newState,
  ) {
    _state = newState;

    for (final listener
        in List<void Function(AuthState)>.from(
      _listeners,
    )) {
      listener(_state);
    }
  }

  // ==========================================================
  // RESTORE SESSION
  // ==========================================================

  Future<AuthState> restoreSession() async {
    _setState(
      const AuthState.checking(),
    );

    try {
      final accessToken =
          await storage.getAccessToken();

      if (accessToken == null ||
          accessToken.trim().isEmpty) {
        _setState(
          const AuthState.unauthenticated(),
        );

        return _state;
      }

      final refreshToken =
          await storage.getRefreshToken();

      final userId =
          await storage.getUserId();

      final patientId =
          await storage.getPatientId();

      final organizationId =
          await storage.getOrganizationId();

      final facilityId =
          await storage.getFacilityId();

      final displayName =
          await storage.getDisplayName();

      final patientNumber =
          await storage.getPatientNumber();

      final email =
          await storage.getEmail();

      final phone =
          await storage.getPhone();

      _setState(
        AuthState.authenticated(
          accessToken: accessToken,
          refreshToken: refreshToken,
          userId: userId,
          patientId: patientId,
          organizationId:
              organizationId,
          facilityId: facilityId,
          displayName: displayName,
          patientNumber:
              patientNumber,
          email: email,
          phone: phone,
        ),
      );

      return _state;
    } catch (e) {
      await _clearStoredSession();

      _setState(
        const AuthState.unauthenticated(),
      );

      return _state;
    }
  }

  // ==========================================================
  // LOGIN
  // ==========================================================

  Future<AuthState> login({
    required String identifier,
    required String password,
  }) async {
    _setState(
      const AuthState.checking(),
    );

    try {
      final response =
          await apiClient.post<
              Map<String, dynamic>>(
        '/auth/login',
        body: {
          'identifier':
              identifier.trim(),
          'password': password,
        },
        dataParser: (json) {
          if (json is Map) {
            return Map<String, dynamic>.from(
              json,
            );
          }

          throw const FormatException(
            'Invalid authentication payload.',
          );
        },
      );

      final data =
          response.requireData();

      final authData =
          _parseAuthenticationData(
        data,
      );

      await _saveSession(
        authData,
      );

      final newState =
          AuthState.authenticated(
       accessToken:
    authData.accessToken!,
        refreshToken:
            authData.refreshToken,
        userId:
            authData.userId,
        patientId:
            authData.patientId,
        organizationId:
            authData.organizationId,
        facilityId:
            authData.facilityId,
        displayName:
            authData.displayName,
        patientNumber:
            authData.patientNumber,
        email:
            authData.email,
        phone:
            authData.phone,
      );

      _setState(newState);

      return newState;
    } on ApiException catch (e) {
      final errorState =
          AuthState.error(
        message: e.message,
        code: e.code,
      );

      _setState(errorState);

      return errorState;
    } catch (e) {
      final errorState =
          AuthState.error(
        message:
            'Unable to sign in. Please try again.',
      );

      _setState(errorState);

      return errorState;
    }
  }

  // ==========================================================
  // REGISTER
  // ==========================================================

  /// Owner decision 2026-12-06: a new account needs the one-time code from
  /// reception ([receptionCode]); the server creates the login only with a
  /// valid, unused code and links it to that hospital record in one step.
  /// Public sign-up without a code is off on the server.
  Future<AuthState> register({
    String? receptionCode,
    String? locale,
    String fullName = '',
    String phone = '',
    String? email,
    required String password,
    String? dateOfBirth,
    String? sex,
    String? address,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) async {
    _setState(
      const AuthState.checking(),
    );

    try {
      final body =
          <String, dynamic>{
        'fullName':
            fullName.trim(),
        'phone':
            phone.trim(),
        'password':
            password,
      };

      if (email != null &&
          email.trim().isNotEmpty) {
        body['email'] =
            email.trim();
      }

      if (dateOfBirth != null &&
          dateOfBirth
              .trim()
              .isNotEmpty) {
        body['dateOfBirth'] =
            dateOfBirth.trim();
      }

      if (sex != null &&
          sex.trim().isNotEmpty) {
        body['sex'] =
            sex.trim();
      }

      if (address != null &&
          address.trim().isNotEmpty) {
        body['address'] =
            address.trim();
      }

      if (emergencyContactName !=
              null &&
          emergencyContactName
              .trim()
              .isNotEmpty) {
        body[
                'emergencyContactName'] =
            emergencyContactName
                .trim();
      }

      if (emergencyContactPhone !=
              null &&
          emergencyContactPhone
              .trim()
              .isNotEmpty) {
        body[
                'emergencyContactPhone'] =
            emergencyContactPhone
                .trim();
      }

      final response =
          await apiClient.post<
              Map<String, dynamic>>(
        receptionCode != null ? '/auth/register-with-code' : '/auth/register',
        body: receptionCode != null
            ? <String, dynamic>{
                'code': receptionCode.trim(),
                if (email != null) 'email': email.trim(),
                'password': password,
                if (phone.trim().isNotEmpty) 'phone': phone.trim(),
                if (locale != null) 'locale': locale,
              }
            : body,
        dataParser: (json) {
          if (json is Map) {
            return Map<String, dynamic>.from(
              json,
            );
          }

          throw const FormatException(
            'Invalid registration payload.',
          );
        },
      );

      final data =
          response.requireData();

      final authData =
          _parseAuthenticationData(
        data,
      );

      // Some backends require phone/email
      // verification before issuing a token.
      //
      // In that case the backend response may not
      // contain an accessToken.
      if (authData.accessToken != null &&
          authData.accessToken!
              .isNotEmpty) {
        await _saveSession(
          authData,
        );

        final newState =
            AuthState.authenticated(
          accessToken:
              authData.accessToken!,
          refreshToken:
              authData.refreshToken,
          userId:
              authData.userId,
          patientId:
              authData.patientId,
          organizationId:
              authData.organizationId,
          facilityId:
              authData.facilityId,
          displayName:
              authData.displayName,
          patientNumber:
              authData.patientNumber,
          email:
              authData.email,
          phone:
              authData.phone,
        );

        _setState(newState);

        return newState;
      }

      const unauthenticated =
          AuthState.unauthenticated();

      _setState(
        unauthenticated,
      );

      return unauthenticated;
    } on ApiException catch (e) {
      final errorState =
          AuthState.error(
        message: e.message,
        code: e.code,
      );

      _setState(errorState);

      return errorState;
    } catch (e) {
      final errorState =
          AuthState.error(
        message:
            'Unable to create your account. Please try again.',
      );

      _setState(errorState);

      return errorState;
    }
  }

  // ==========================================================
  // LOGOUT
  // ==========================================================

  Future<void> logout() async {
    try {
      // Only call the backend logout endpoint when
      // there is an authenticated session.
      if (isAuthenticated) {
        try {
          await apiClient.post<dynamic>(
            '/auth/logout',
          );
        } catch (_) {
          // A local logout should still happen if the
          // server logout fails.
        }
      }
    } finally {
      await _clearStoredSession();

      _setState(
        const AuthState.unauthenticated(),
      );
    }
  }

  // ==========================================================
  // TOKEN REFRESH
  // ==========================================================

  Future<bool> refreshSession() async {
    final refreshToken =
        await storage.getRefreshToken();

    if (refreshToken == null ||
        refreshToken.trim().isEmpty) {
      return false;
    }

    try {
      final response =
          await apiClient.post<
              Map<String, dynamic>>(
        '/auth/refresh',
        body: {
          'refreshToken':
              refreshToken,
        },
        dataParser: (json) {
          if (json is Map) {
            return Map<String, dynamic>.from(
              json,
            );
          }

          throw const FormatException(
            'Invalid refresh response.',
          );
        },
      );

      final data =
          response.requireData();

      final authData =
          _parseAuthenticationData(
        data,
      );

      final newAccessToken =
          authData.accessToken;

      if (newAccessToken == null ||
          newAccessToken.isEmpty) {
        return false;
      }

      await _saveSession(
        authData,
      );

      _setState(
        AuthState.authenticated(
          accessToken:
              newAccessToken,
          refreshToken:
              authData.refreshToken ??
                  refreshToken,
          userId:
              authData.userId ??
                  _state.userId,
          patientId:
              authData.patientId ??
                  _state.patientId,
          organizationId:
              authData.organizationId ??
                  _state.organizationId,
          facilityId:
              authData.facilityId ??
                  _state.facilityId,
          displayName:
              authData.displayName ??
                  _state.displayName,
          patientNumber:
              authData.patientNumber ??
                  _state.patientNumber,
          email:
              authData.email ??
                  _state.email,
          phone:
              authData.phone ??
                  _state.phone,
        ),
      );

      return true;
    } on ApiException catch (e) {
      // The server no longer accepts this sign-in (expired or signed out
      // elsewhere): remove it, so the patient signs in again. A network
      // problem keeps the saved sign-in.
      if (e.isUnauthorized || e.statusCode == 400 || e.statusCode == 403) {
        await _clearStoredSession();
        _setState(const AuthState.unauthenticated());
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  // ==========================================================
  // CURRENT USER
  // ==========================================================

  Future<AuthState> fetchCurrentUser() async {
    try {
      final response =
          await apiClient.get<
              Map<String, dynamic>>(
        '/auth/me',
        dataParser: (json) {
          if (json is Map) {
            return Map<String, dynamic>.from(
              json,
            );
          }

          throw const FormatException(
            'Invalid current-user payload.',
          );
        },
      );

      final data =
          response.requireData();

      final authData =
          _parseAuthenticationData(
        data,
      );

      _setState(
        AuthState.authenticated(
          accessToken:
              _state.accessToken!,
          refreshToken:
              _state.refreshToken,
          userId:
              authData.userId ??
                  _state.userId,
          patientId:
              authData.patientId ??
                  _state.patientId,
          organizationId:
              authData.organizationId ??
                  _state.organizationId,
          facilityId:
              authData.facilityId ??
                  _state.facilityId,
          displayName:
              authData.displayName ??
                  _state.displayName,
          patientNumber:
              authData.patientNumber ??
                  _state.patientNumber,
          email:
              authData.email ??
                  _state.email,
          phone:
              authData.phone ??
                  _state.phone,
        ),
      );

      await _saveStateDetails();

      return _state;
    } on ApiException catch (e) {
      if (e.isUnauthorized) {
        await _clearStoredSession();

        _setState(
          const AuthState.unauthenticated(),
        );
      }

      rethrow;
    }
  }

  // ==========================================================
  // CLEAR ERROR
  // ==========================================================

  void clearError() {
    if (_state.hasError) {
      _setState(
        const AuthState.unauthenticated(),
      );
    }
  }

  // ==========================================================
  // SAVE SESSION
  // ==========================================================

  Future<void> _saveSession(
    _AuthData data,
  ) async {
    final token =
        data.accessToken;

    if (token != null &&
        token.isNotEmpty) {
      await storage
          .saveAccessToken(token);
    }

    final refreshToken =
        data.refreshToken;

    if (refreshToken != null &&
        refreshToken.isNotEmpty) {
      await storage
          .saveRefreshToken(
        refreshToken,
      );
    }

    await _saveOptional(
      data.userId,
      storage.saveUserId,
    );

    await _saveOptional(
      data.patientId,
      storage.savePatientId,
    );

    await _saveOptional(
      data.organizationId,
      storage.saveOrganizationId,
    );

    await _saveOptional(
      data.facilityId,
      storage.saveFacilityId,
    );

    await _saveOptional(
      data.displayName,
      storage.saveDisplayName,
    );

    await _saveOptional(
      data.patientNumber,
      storage.savePatientNumber,
    );

    await _saveOptional(
      data.email,
      storage.saveEmail,
    );

    await _saveOptional(
      data.phone,
      storage.savePhone,
    );
  }

  Future<void> _saveStateDetails() async {
    await _saveOptional(
      _state.userId,
      storage.saveUserId,
    );

    await _saveOptional(
      _state.patientId,
      storage.savePatientId,
    );

    await _saveOptional(
      _state.organizationId,
      storage.saveOrganizationId,
    );

    await _saveOptional(
      _state.facilityId,
      storage.saveFacilityId,
    );

    await _saveOptional(
      _state.displayName,
      storage.saveDisplayName,
    );

    await _saveOptional(
      _state.patientNumber,
      storage.savePatientNumber,
    );

    await _saveOptional(
      _state.email,
      storage.saveEmail,
    );

    await _saveOptional(
      _state.phone,
      storage.savePhone,
    );
  }

  Future<void> _saveOptional(
    String? value,
    Future<void> Function(String value)
        save,
  ) async {
    if (value == null ||
        value.trim().isEmpty) {
      return;
    }

    await save(
      value.trim(),
    );
  }

  // ==========================================================
  // CLEAR SESSION
  // ==========================================================

  Future<void> _clearStoredSession() async {
    await storage.clearAll();
  }

  // ==========================================================
  // PARSE AUTH RESPONSE
  // ==========================================================

  _AuthData _parseAuthenticationData(
    Map<String, dynamic> data,
  ) {
    // Supports:
    //
    // {
    //   "accessToken": "...",
    //   "refreshToken": "...",
    //   "user": {...},
    //   "patient": {...}
    // }
    //
    // and also:
    //
    // {
    //   "token": "...",
    //   "userId": "...",
    //   "patientId": "..."
    // }

    final user =
        _map(data['user']);

    final patient =
        _map(data['patient']);

    final account =
        _map(data['account']);

    // Dig into Supabase's metadata where our SQL script injected the IDs
    final appMeta =
        _map(user?['app_metadata']) ??
        _map(user?['raw_app_meta_data']) ??
        _map(data['app_metadata']);

    final accessToken =
        _string(
      data['accessToken'],
    ) ??
        _string(
          data['access_token'],
        ) ??
        _string(
          data['token'],
        );

    final refreshToken =
        _string(
      data['refreshToken'],
    ) ??
            _string(
              data['refresh_token'],
            );

    final userId =
        _string(data['userId']) ??
            _string(
              data['user_id'],
            ) ??
            _string(
              user?['id'],
            ) ??
            _string(
              account?['id'],
            );

    final patientId =
        _string(
          data['patientId'],
        ) ??
        _string(
          data['patient_id'],
        ) ??
        _string(
          patient?['id'],
        ) ??
        _string(
          appMeta?['patientId'],
        ) ??
        _string(
          appMeta?['patient_id'],
        );

    final organizationId =
        _string(
          data['organizationId'],
        ) ??
        _string(
          data['organization_id'],
        ) ??
        _string(
          user?['organizationId'],
        ) ??
        _string(
          user?['organization_id'],
        ) ??
        _string(
          patient?['organizationId'],
        ) ??
        _string(
          patient?['organization_id'],
        ) ??
        _string(
          appMeta?['organizationId'],
        ) ??
        _string(
          appMeta?['organization_id'],
        );

    final facilityId =
        _string(
          data['facilityId'],
        ) ??
        _string(
          data['facility_id'],
        ) ??
        _string(
          user?['facilityId'],
        ) ??
        _string(
          user?['facility_id'],
        ) ??
        _string(
          patient?['facilityId'],
        ) ??
        _string(
          patient?['facility_id'],
        );

    final displayName =
        _string(
          data['displayName'],
        ) ??
        _string(
          data['display_name'],
        ) ??
        _string(
          patient?['fullName'],
        ) ??
        _string(
          patient?['full_name'],
        ) ??
        _string(
          user?['fullName'],
        ) ??
        _string(
          user?['full_name'],
        ) ??
        _string(
          data['fullName'],
        ) ??
        _string(
          data['full_name'],
        );

    final patientNumber =
        _string(
          data['patientNumber'],
        ) ??
        _string(
          data['patient_number'],
        ) ??
        _string(
          patient?['patientNumber'],
        ) ??
        _string(
          patient?['patient_number'],
        );

    final email =
        _string(
          data['email'],
        ) ??
        _string(
          patient?['email'],
        ) ??
        _string(
          user?['email'],
        );

    final phone =
        _string(
          data['phone'],
        ) ??
        _string(
          data['phoneNumber'],
        ) ??
        _string(
          patient?['phone'],
        ) ??
        _string(
          user?['phone'],
        );

    return _AuthData(
      accessToken:
          accessToken,
      refreshToken:
          refreshToken,
      userId: userId,
      patientId:
          patientId,
      organizationId:
          organizationId,
      facilityId:
          facilityId,
      displayName:
          displayName,
      patientNumber:
          patientNumber,
      email: email,
      phone: phone,
    );
  }

  Map<String, dynamic>? _map(
    dynamic value,
  ) {
    if (value is Map) {
      return Map<String, dynamic>.from(
        value,
      );
    }

    return null;
  }

  String? _string(
    dynamic value,
  ) {
    if (value == null) {
      return null;
    }

    final result =
        value.toString().trim();

    if (result.isEmpty) {
      return null;
    }

    return result;
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  void dispose() {
    _listeners.clear();
  }
}

// ============================================================
// INTERNAL AUTH DATA
// ============================================================

class _AuthData {
  final String? accessToken;
  final String? refreshToken;
  final String? userId;
  final String? patientId;
  final String? organizationId;
  final String? facilityId;
  final String? displayName;
  final String? patientNumber;
  final String? email;
  final String? phone;

  const _AuthData({
    this.accessToken,
    this.refreshToken,
    this.userId,
    this.patientId,
    this.organizationId,
    this.facilityId,
    this.displayName,
    this.patientNumber,
    this.email,
    this.phone,
  });
}

// ============================================================
// AUTH STORAGE
// ============================================================
///
/// Storage abstraction.
///
/// IMPORTANT:
/// For production, implement this using encrypted/secure
/// storage appropriate to Android/iOS.
///
/// This interface keeps AuthService independent from the
/// storage package.
///

abstract interface class AuthStorage {
  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<String?> getUserId();

  Future<String?> getPatientId();

  Future<String?> getOrganizationId();

  Future<String?> getFacilityId();

  Future<String?> getDisplayName();

  Future<String?> getPatientNumber();

  Future<String?> getEmail();

  Future<String?> getPhone();

  Future<void> saveAccessToken(
    String value,
  );

  Future<void> saveRefreshToken(
    String value,
  );

  Future<void> saveUserId(
    String value,
  );

  Future<void> savePatientId(
    String value,
  );

  Future<void> saveOrganizationId(
    String value,
  );

  Future<void> saveFacilityId(
    String value,
  );

  Future<void> saveDisplayName(
    String value,
  );

  Future<void> savePatientNumber(
    String value,
  );

  Future<void> saveEmail(
    String value,
  );

  Future<void> savePhone(
    String value,
  );

  Future<void> clearAll();
}

class MemoryAuthStorage implements AuthStorage {
  static final MemoryAuthStorage _instance = MemoryAuthStorage._internal();
  factory MemoryAuthStorage() => _instance;
  MemoryAuthStorage._internal();

  final Map<String, String> _values =
      <String, String>{};

  static const String _accessToken =
      'accessToken';
  static const String _refreshToken =
      'refreshToken';

  static const String _userId =
      'userId';

  static const String _patientId =
      'patientId';

  static const String _organizationId =
      'organizationId';

  static const String _facilityId =
      'facilityId';

  static const String _displayName =
      'displayName';

  static const String _patientNumber =
      'patientNumber';

  static const String _email =
      'email';

  static const String _phone =
      'phone';

  @override
  Future<String?> getAccessToken() async =>
      _values[_accessToken];

  @override
  Future<String?> getRefreshToken() async =>
      _values[_refreshToken];

  @override
  Future<String?> getUserId() async =>
      _values[_userId];

  @override
  Future<String?> getPatientId() async =>
      _values[_patientId];

  @override
  Future<String?> getOrganizationId() async =>
      _values[_organizationId];

  @override
  Future<String?> getFacilityId() async =>
      _values[_facilityId];

  @override
  Future<String?> getDisplayName() async =>
      _values[_displayName];

  @override
  Future<String?> getPatientNumber() async =>
      _values[_patientNumber];

  @override
  Future<String?> getEmail() async =>
      _values[_email];

  @override
  Future<String?> getPhone() async =>
      _values[_phone];

  @override
  Future<void> saveAccessToken(
    String value,
  ) async {
    _values[_accessToken] = value;
  }

  @override
  Future<void> saveRefreshToken(
    String value,
  ) async {
    _values[_refreshToken] = value;
  }

  @override
  Future<void> saveUserId(
    String value,
  ) async {
    _values[_userId] = value;
  }

  @override
  Future<void> savePatientId(
    String value,
  ) async {
    _values[_patientId] = value;
  }

  @override
  Future<void> saveOrganizationId(
    String value,
  ) async {
    _values[_organizationId] = value;
  }

  @override
  Future<void> saveFacilityId(
    String value,
  ) async {
    _values[_facilityId] = value;
  }

  @override
  Future<void> saveDisplayName(
    String value,
  ) async {
    _values[_displayName] = value;
  }

  @override
  Future<void> savePatientNumber(
    String value,
  ) async {
    _values[_patientNumber] = value;
  }

  @override
  Future<void> saveEmail(
    String value,
  ) async {
    _values[_email] = value;
  }

  @override
  Future<void> savePhone(
    String value,
  ) async {
    _values[_phone] = value;
  }

  @override
  Future<void> clearAll() async {
    _values.clear();
  }
}