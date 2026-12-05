import 'package:flutter/foundation.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// AUTHENTICATION STATE
/// ============================================================
///
/// Central state for the currently authenticated patient.
///
/// The UI can listen to this state and react to:
///
/// - checking
/// - authenticated
/// - unauthenticated
/// - error
///
/// No API/network code belongs in this file.
///

enum AuthStatus {
  /// App is checking whether a saved session exists.
  checking,

  /// Patient is authenticated.
  authenticated,

  /// No authenticated patient exists.
  unauthenticated,

  /// Authentication operation failed.
  error,
}

@immutable
class AuthState {
  final AuthStatus status;

  /// Current access token, when authenticated.
  final String? accessToken;

  /// Current refresh token, if the backend provides one.
  final String? refreshToken;

  /// Authenticated user ID.
  final String? userId;

  /// Patient ID associated with the authenticated user.
  final String? patientId;

  /// Organization ID.
  final String? organizationId;

  /// Facility ID.
  final String? facilityId;

  /// Patient display name.
  final String? displayName;

  /// Patient number.
  final String? patientNumber;

  /// Email associated with the account.
  final String? email;

  /// Phone associated with the account.
  final String? phone;

  /// Backend error message, when status == error.
  final String? errorMessage;

  /// Optional backend error code.
  final String? errorCode;

  const AuthState({
    required this.status,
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
    this.errorMessage,
    this.errorCode,
  });

  // ==========================================================
  // INITIAL STATES
  // ==========================================================

  const AuthState.checking()
      : status = AuthStatus.checking,
        accessToken = null,
        refreshToken = null,
        userId = null,
        patientId = null,
        organizationId = null,
        facilityId = null,
        displayName = null,
        patientNumber = null,
        email = null,
        phone = null,
        errorMessage = null,
        errorCode = null;

  const AuthState.unauthenticated()
      : status = AuthStatus.unauthenticated,
        accessToken = null,
        refreshToken = null,
        userId = null,
        patientId = null,
        organizationId = null,
        facilityId = null,
        displayName = null,
        patientNumber = null,
        email = null,
        phone = null,
        errorMessage = null,
        errorCode = null;

  // ==========================================================
  // AUTHENTICATED
  // ==========================================================

  const AuthState.authenticated({
    required String accessToken,
    String? refreshToken,
    String? userId,
    String? patientId,
    String? organizationId,
    String? facilityId,
    String? displayName,
    String? patientNumber,
    String? email,
    String? phone,
  })  : status = AuthStatus.authenticated,
        accessToken = accessToken,
        refreshToken = refreshToken,
        userId = userId,
        patientId = patientId,
        organizationId = organizationId,
        facilityId = facilityId,
        displayName = displayName,
        patientNumber = patientNumber,
        email = email,
        phone = phone,
        errorMessage = null,
        errorCode = null;

  // ==========================================================
  // ERROR
  // ==========================================================

  const AuthState.error({
    required String message,
    String? code,
  })  : status = AuthStatus.error,
        accessToken = null,
        refreshToken = null,
        userId = null,
        patientId = null,
        organizationId = null,
        facilityId = null,
        displayName = null,
        patientNumber = null,
        email = null,
        phone = null,
        errorMessage = message,
        errorCode = code;

  // ==========================================================
  // GETTERS
  // ==========================================================

  bool get isChecking =>
      status == AuthStatus.checking;

  bool get isAuthenticated =>
      status == AuthStatus.authenticated &&
      accessToken != null &&
      accessToken!.isNotEmpty;

  bool get isUnauthenticated =>
      status == AuthStatus.unauthenticated;

  bool get hasError =>
      status == AuthStatus.error;

  bool get hasPatient =>
      patientId != null &&
      patientId!.isNotEmpty;

  bool get hasOrganization =>
      organizationId != null &&
      organizationId!.isNotEmpty;

  bool get hasFacility =>
      facilityId != null &&
      facilityId!.isNotEmpty;

  // ==========================================================
  // COPY WITH
  // ==========================================================

  AuthState copyWith({
    AuthStatus? status,
    String? accessToken,
    String? refreshToken,
    String? userId,
    String? patientId,
    String? organizationId,
    String? facilityId,
    String? displayName,
    String? patientNumber,
    String? email,
    String? phone,
    String? errorMessage,
    String? errorCode,
    bool clearAccessToken = false,
    bool clearRefreshToken = false,
    bool clearUserId = false,
    bool clearPatientId = false,
    bool clearOrganizationId = false,
    bool clearFacilityId = false,
    bool clearDisplayName = false,
    bool clearPatientNumber = false,
    bool clearEmail = false,
    bool clearPhone = false,
    bool clearError = false,
  }) {
    return AuthState(
      status:
          status ?? this.status,

      accessToken:
          clearAccessToken
              ? null
              : accessToken ?? this.accessToken,

      refreshToken:
          clearRefreshToken
              ? null
              : refreshToken ?? this.refreshToken,

      userId:
          clearUserId
              ? null
              : userId ?? this.userId,

      patientId:
          clearPatientId
              ? null
              : patientId ?? this.patientId,

      organizationId:
          clearOrganizationId
              ? null
              : organizationId ??
                  this.organizationId,

      facilityId:
          clearFacilityId
              ? null
              : facilityId ??
                  this.facilityId,

      displayName:
          clearDisplayName
              ? null
              : displayName ??
                  this.displayName,

      patientNumber:
          clearPatientNumber
              ? null
              : patientNumber ??
                  this.patientNumber,

      email:
          clearEmail
              ? null
              : email ?? this.email,

      phone:
          clearPhone
              ? null
              : phone ?? this.phone,

      errorMessage:
          clearError
              ? null
              : errorMessage ??
                  this.errorMessage,

      errorCode:
          clearError
              ? null
              : errorCode ??
                  this.errorCode,
    );
  }

  // ==========================================================
  // DEBUG
  // ==========================================================

  @override
  String toString() {
    return 'AuthState('
        'status: ${status.name}, '
        'isAuthenticated: $isAuthenticated, '
        'userId: $userId, '
        'patientId: $patientId, '
        'patientNumber: $patientNumber'
        ')';
  }
}