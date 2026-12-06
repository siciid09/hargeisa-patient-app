import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import 'health_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// HEALTH CONTROLLER — PRODUCTION
/// ============================================================
///
/// Responsibilities:
/// - Observe the shared authentication session.
/// - Never request private health data while signed out.
/// - Load the authenticated patient's real health overview.
/// - Clear private data immediately on logout/account change.
/// - Protect against stale in-flight responses after logout.
/// - Expose initial-loading, refresh, error and loaded states.
/// - Select the nearest valid future appointment from real data.
/// ============================================================
class HealthController extends ChangeNotifier {
  final ApiClient apiClient;
  final AuthService authService;

  HealthController({
    ApiClient? apiClient,
    AuthService? authService,
  })  : apiClient = apiClient ?? AppServices.apiClient,
        authService = authService ?? AppServices.authService;

  HealthOverview? _data;
  AuthState? _authState;

  bool _initialized = false;
  bool _isLoading = false;
  bool _isRefreshing = false;
  bool _hasLoaded = false;
  String? _errorMessage;

  /// Incremented whenever the authenticated identity changes.
  /// Any older request finishing afterwards is ignored.
  int _requestVersion = 0;

  HealthOverview? get data => _data;

  AuthState get authState => _authState ?? authService.state;

  bool get isAuthenticated => authState.isAuthenticated;

  bool get isCheckingAuth => authState.status == AuthStatus.checking;

  bool get isLoading => _isLoading;

  bool get isRefreshing => _isRefreshing;

  bool get hasLoaded => _hasLoaded;

  String? get errorMessage => _errorMessage;

  bool get hasError =>
      _errorMessage != null && _errorMessage!.trim().isNotEmpty;

  bool get hasData => _data != null;

  String? get patientId => _data?.patientId ?? authState.patientId;

  /// Call once from HealthPage.initState().
  Future<void> initialize() async {
    if (_initialized) {
      if (isAuthenticated && _data == null && !_isLoading) {
        await load();
      }
      return;
    }

    _initialized = true;

    // Seed before registering because AuthService.addListener()
    // immediately invokes the listener with the current state.
    _authState = authService.state;
    authService.addListener(_onAuthStateChanged);

    if (isAuthenticated) {
      await load();
    } else {
      _clearPrivateState(notify: true);
    }
  }

  void _onAuthStateChanged(AuthState state) {
    final previous = _authState;
    final wasAuthenticated = previous?.isAuthenticated ?? false;
    final previousPatientId = previous?.patientId;

    _authState = state;

    if (state.status == AuthStatus.checking) {
      notifyListeners();
      return;
    }

    if (!state.isAuthenticated) {
      // Invalidate any request that may still be in flight.
      _requestVersion++;
      _clearPrivateState(notify: true);
      return;
    }

    final accountChanged =
        wasAuthenticated && previousPatientId != state.patientId;

    if (!wasAuthenticated || accountChanged) {
      _requestVersion++;

      // Never allow the previous patient's data to remain visible.
      _data = null;
      _errorMessage = null;
      _hasLoaded = false;
      _isLoading = false;
      _isRefreshing = false;

      notifyListeners();

      unawaited(load());
      return;
    }

    notifyListeners();
  }

  /// Initial/retry load.
  Future<void> load() async {
    if (!isAuthenticated) {
      _clearPrivateState(notify: true);
      return;
    }

    if (_isLoading || _isRefreshing) {
      return;
    }

    await _fetch(refreshing: false);
  }

  /// User-initiated refresh.
  Future<void> refresh() async {
    if (!isAuthenticated) {
      _clearPrivateState(notify: true);
      return;
    }

    if (_isLoading || _isRefreshing) {
      return;
    }

    await _fetch(refreshing: true);
  }

  Future<void> _fetch({
    required bool refreshing,
  }) async {
    final version = ++_requestVersion;

    if (refreshing) {
      _isRefreshing = true;
    } else {
      _isLoading = true;
    }

    _errorMessage = null;
    notifyListeners();

    try {
      final response =
          await apiClient.get<Map<String, dynamic>>(
        '/patients/me/health',
        dataParser: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          }

          if (json is Map) {
            return Map<String, dynamic>.from(json);
          }

          return <String, dynamic>{};
        },
      );

      // The user may have logged out or switched accounts while
      // the network request was running.
      if (version != _requestVersion || !isAuthenticated) {
        return;
      }

      final payload = response.data;

      if (payload == null || payload.isEmpty) {
        _data = null;
        _hasLoaded = true;
        _errorMessage = null;
        return;
      }

      notLinked = false;
      _data = HealthOverview.fromJson(payload);
      _hasLoaded = true;
      _errorMessage = null;
    } on ApiException catch (e) {
      if (version != _requestVersion || !isAuthenticated) {
        return;
      }

      _hasLoaded = true;
      notLinked = e.isNotFound;
      _errorMessage = e.message.trim().isNotEmpty
          ? e.message.trim()
          : 'Unable to load your health information.';
    } catch (_) {
      if (version != _requestVersion || !isAuthenticated) {
        return;
      }

      _hasLoaded = true;
      _errorMessage =
          'Unable to load your health information. Please try again.';
    } finally {
      if (version == _requestVersion) {
        _isLoading = false;
        _isRefreshing = false;
        notifyListeners();
      }
    }
  }

  /// The app login is not linked to a hospital record yet (server 404).
  bool notLinked = false;

  /// Useful after returning from the authentication route.
  /// Normally the auth listener handles this automatically.
  Future<void> syncAfterAuthNavigation() async {
    _authState = authService.state;

    if (isAuthenticated && _data == null && !_isLoading) {
      await load();
    } else {
      notifyListeners();
    }
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  void _clearPrivateState({
    required bool notify,
  }) {
    _data = null;
    _errorMessage = null;
    _hasLoaded = false;
    _isLoading = false;
    _isRefreshing = false;

    if (notify) {
      notifyListeners();
    }
  }

  /// Nearest valid future appointment.
  ///
  /// HealthAppointment.isEligibleUpcoming already excludes
  /// cancelled/rescheduled/past appointments according to the model.
  HealthAppointment? get upcomingAppointment {
    final appointments =
        _data?.appointments ?? const <HealthAppointment>[];

    final eligible = appointments
        .where((appointment) => appointment.isEligibleUpcoming)
        .toList()
      ..sort(
        (a, b) {
          final aDate =
              a.scheduledAt ?? DateTime(9999, 12, 31);
          final bDate =
              b.scheduledAt ?? DateTime(9999, 12, 31);

          return aDate.compareTo(bDate);
        },
      );

    return eligible.isEmpty ? null : eligible.first;
  }

  @override
  void dispose() {
    _requestVersion++;
    authService.removeListener(_onAuthStateChanged);
    super.dispose();
  }
}
