import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../auth/auth_service.dart';
import '../auth/auth_state.dart';
import '../lib/core/network/api_exception.dart';
import 'settings_models.dart';

/// Controller for Settings & Support.
///
/// Settings deliberately contains only state that is actually supported by
/// the current application infrastructure. It does not pretend to persist
/// notification, language, theme, or other preferences when no persistence
/// service exists yet.
class SettingsController extends ChangeNotifier {
  final AuthService authService;

  SettingsUserSnapshot _user = const SettingsUserSnapshot.signedOut();
  bool _isRefreshing = false;
  bool _isSigningOut = false;
  String? _errorMessage;
  int _operationId = 0;
  bool _disposed = false;

  SettingsController({required this.authService}) {
    authService.addListener(_onAuthStateChanged);
    _syncFromAuth(authService.state, notify: false);
  }

  SettingsUserSnapshot get user => _user;
  bool get isAuthenticated => _user.isAuthenticated;
  bool get isRefreshing => _isRefreshing;
  bool get isSigningOut => _isSigningOut;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null && _errorMessage!.trim().isNotEmpty;

  List<SettingsSectionModel> get sections {
    final accountItems = <SettingsItemModel>[
      const SettingsItemModel(
        id: 'profile',
        title: 'Profile & personal information',
        subtitle: 'View or update your patient profile',
        icon: Icons.person_outline,
      ),
      const SettingsItemModel(
        id: 'security',
        title: 'Password & security',
        subtitle: 'Manage your account security',
        icon: Icons.lock_outline,
      ),
    ];

    final supportItems = <SettingsItemModel>[
      const SettingsItemModel(
        id: 'support',
        title: 'Help & support',
        subtitle: 'Get help with the patient portal',
        icon: Icons.support_agent_outlined,
      ),
      const SettingsItemModel(
        id: 'about',
        title: 'About this app',
        subtitle: 'Application information',
        icon: Icons.info_outline,
      ),
    ];

    return [
      SettingsSectionModel(
        id: 'account',
        title: 'ACCOUNT',
        items: accountItems,
      ),
      SettingsSectionModel(
        id: 'support',
        title: 'SUPPORT',
        items: supportItems,
      ),
    ];
  }

  void _onAuthStateChanged(AuthState state) {
    _syncFromAuth(state);
  }

  void _syncFromAuth(AuthState state, {bool notify = true}) {
    final authenticated = state.isAuthenticated;
    _user = SettingsUserSnapshot.fromValues(
      displayName: state.displayName,
      email: state.email,
      phone: state.phone,
      patientNumber: state.patientNumber,
      patientId: state.patientId,
      isAuthenticated: authenticated,
    );

    if (!authenticated) {
      _isSigningOut = false;
    }

    if (notify && !_disposed) notifyListeners();
  }

  Future<void> refresh() async {
    if (!authService.isAuthenticated) {
      _syncFromAuth(authService.state);
      return;
    }

    final requestId = ++_operationId;
    _isRefreshing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await authService.fetchCurrentUser();
      if (_disposed || requestId != _operationId) return;
      _syncFromAuth(authService.state, notify: false);
    } on ApiException catch (error) {
      if (_disposed || requestId != _operationId) return;
      _errorMessage = error.message;
    } catch (_) {
      if (_disposed || requestId != _operationId) return;
      _errorMessage = 'Unable to refresh your account. Please try again.';
    } finally {
      if (!_disposed && requestId == _operationId) {
        _isRefreshing = false;
        notifyListeners();
      }
    }
  }

  Future<bool> logout() async {
    if (_isSigningOut) return false;

    final requestId = ++_operationId;
    _isSigningOut = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await authService.logout();
      if (_disposed || requestId != _operationId) return true;
      _syncFromAuth(authService.state, notify: false);
      return true;
    } on ApiException catch (error) {
      if (_disposed || requestId != _operationId) return false;
      _errorMessage = error.message;
      return false;
    } catch (_) {
      if (_disposed || requestId != _operationId) return false;
      _errorMessage = 'Unable to sign out. Please try again.';
      return false;
    } finally {
      if (!_disposed && requestId == _operationId) {
        _isSigningOut = false;
        notifyListeners();
      }
    }
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _operationId++;
    authService.removeListener(_onAuthStateChanged);
    super.dispose();
  }
}
