import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_service.dart';

/// The sign-in kept in the phone's secure storage (Android Keystore,
/// iOS Keychain), so the patient stays signed in after closing the app.
/// Nothing is kept in plain files, and Android backup is switched off in the
/// manifest so the sign-in is never copied to a cloud backup.
class SecureAuthStorage implements AuthStorage {
  SecureAuthStorage({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
            );

  final FlutterSecureStorage _storage;

  static const _prefix = 'hgh.auth.';
  static const _keys = [
    'accessToken',
    'refreshToken',
    'userId',
    'patientId',
    'organizationId',
    'facilityId',
    'displayName',
    'patientNumber',
    'email',
    'phone',
  ];

  Future<String?> _read(String key) async {
    try {
      final value = await _storage.read(key: '$_prefix$key');
      return (value == null || value.isEmpty) ? null : value;
    } catch (_) {
      // A damaged store (for example after restoring a phone) means: sign in again.
      return null;
    }
  }

  Future<void> _write(String key, String value) =>
      _storage.write(key: '$_prefix$key', value: value);

  @override
  Future<String?> getAccessToken() => _read('accessToken');
  @override
  Future<String?> getRefreshToken() => _read('refreshToken');
  @override
  Future<String?> getUserId() => _read('userId');
  @override
  Future<String?> getPatientId() => _read('patientId');
  @override
  Future<String?> getOrganizationId() => _read('organizationId');
  @override
  Future<String?> getFacilityId() => _read('facilityId');
  @override
  Future<String?> getDisplayName() => _read('displayName');
  @override
  Future<String?> getPatientNumber() => _read('patientNumber');
  @override
  Future<String?> getEmail() => _read('email');
  @override
  Future<String?> getPhone() => _read('phone');

  @override
  Future<void> saveAccessToken(String value) => _write('accessToken', value);
  @override
  Future<void> saveRefreshToken(String value) => _write('refreshToken', value);
  @override
  Future<void> saveUserId(String value) => _write('userId', value);
  @override
  Future<void> savePatientId(String value) => _write('patientId', value);
  @override
  Future<void> saveOrganizationId(String value) => _write('organizationId', value);
  @override
  Future<void> saveFacilityId(String value) => _write('facilityId', value);
  @override
  Future<void> saveDisplayName(String value) => _write('displayName', value);
  @override
  Future<void> savePatientNumber(String value) => _write('patientNumber', value);
  @override
  Future<void> saveEmail(String value) => _write('email', value);
  @override
  Future<void> savePhone(String value) => _write('phone', value);

  @override
  Future<void> clearAll() async {
    for (final key in _keys) {
      try {
        await _storage.delete(key: '$_prefix$key');
      } catch (_) {}
    }
  }
}
