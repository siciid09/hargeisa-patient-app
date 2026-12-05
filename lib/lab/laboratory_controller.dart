import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lab/laboratory_models.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import '../health/health_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LABORATORY CONTROLLER — PRODUCTION
/// ============================================================
///
/// Responsibilities:
/// - Observe the authenticated patient session.
/// - Load real laboratory results.
/// - Never create fake laboratory records.
/// - Never expose another patient's laboratory data.
/// - Use the authenticated patient health endpoint.
/// - Support loading, refreshing and error states.
/// - Support local search and filtering.
/// - Support selecting a laboratory result.
/// - Protect against stale network responses.
/// - Clear private laboratory data on logout.
/// - Remain compatible with shared AppServices.
///
/// Primary backend source:
///
///     GET /patients/me/health
///
/// Backend laboratory source:
///
///     hms.lab_results
///     hms.lab_result_items
///
/// The health endpoint already exposes:
///
///     labResults
///
/// Each HealthLabResult is created directly from the backend
/// laboratory result payload.
/// ============================================================

class LaboratoryController extends ChangeNotifier {
  // ============================================================
  // DEPENDENCIES
  // ============================================================

  final ApiClient apiClient;
  final AuthService authService;

  LaboratoryController({
    ApiClient? apiClient,
    AuthService? authService,
  })  : apiClient = apiClient ?? AppServices.apiClient,
        authService = authService ?? AppServices.authService;

  // ============================================================
  // PRIVATE STATE
  // ============================================================

  List<HealthLabResult> _results =
      const <HealthLabResult>[];

  AuthState? _authState;

  bool _initialized = false;
  bool _isLoading = false;
  bool _isRefreshing = false;
  bool _hasLoaded = false;

  String? _errorMessage;

  String _searchQuery = '';

  LaboratoryFilter _filter =
      LaboratoryFilter.all;

  HealthLabResult? _selectedResult;

  int _requestVersion = 0;

  // ============================================================
  // AUTH
  // ============================================================

  AuthState get authState =>
      _authState ?? authService.state;

  bool get isAuthenticated =>
      authState.isAuthenticated;

  bool get isCheckingAuth =>
      authState.status == AuthStatus.checking;

  String? get patientId =>
      authState.patientId;

  // ============================================================
  // STATE
  // ============================================================

  bool get isLoading =>
      _isLoading;

  bool get isRefreshing =>
      _isRefreshing;

  bool get hasLoaded =>
      _hasLoaded;

  bool get hasData =>
      _hasLoaded;

  String? get errorMessage =>
      _errorMessage;

  bool get hasError =>
      _errorMessage != null &&
      _errorMessage!.trim().isNotEmpty;

  // ============================================================
  // RAW RESULTS
  // ============================================================

  List<HealthLabResult> get results =>
      List<HealthLabResult>.unmodifiable(
        _results,
      );

  HealthLabResult? get selectedResult =>
      _selectedResult;

  // ============================================================
  // FILTERED RESULTS
  // ============================================================

  List<HealthLabResult> get visibleResults {
    Iterable<HealthLabResult> filtered;

    switch (_filter) {
      case LaboratoryFilter.all:
        filtered = _results;
        break;

      case LaboratoryFilter.available:
        filtered = _results.where(
          _isAvailable,
        );
        break;

      case LaboratoryFilter.pending:
        filtered = _results.where(
          _isPending,
        );
        break;

      case LaboratoryFilter.critical:
        filtered = _results.where(
          (result) => result.critical,
        );
        break;
    }

    final query =
        _searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return List<HealthLabResult>.unmodifiable(
        filtered,
      );
    }

    filtered = filtered.where(
      (result) {
        final raw = result.raw;

        final values = <String?>[
          result.title,
          result.value,
          result.unit,
          result.referenceRange,
          result.status,
          result.date,
          _string(raw['result_text']),
          _string(raw['resultText']),
          _string(raw['conclusion']),
          _string(raw['lab_order_id']),
          _string(raw['labOrderId']),
          _string(raw['specimen_id']),
          _string(raw['specimenId']),
        ];

        return values.any(
          (value) =>
              value != null &&
              value
                  .trim()
                  .toLowerCase()
                  .contains(query),
        );
      },
    );

    return List<HealthLabResult>.unmodifiable(
      filtered,
    );
  }

  // ============================================================
  // COUNTS
  // ============================================================

  int get totalCount =>
      _results.length;

  int get availableCount =>
      _results.where(_isAvailable).length;

  int get pendingCount =>
      _results.where(_isPending).length;

  int get criticalCount =>
      _results
          .where(
            (result) => result.critical,
          )
          .length;

  int get completedCount =>
      _results
          .where(
            (result) =>
                _normalizedStatus(result.status) ==
                    'final' ||
                _normalizedStatus(result.status) ==
                    'completed' ||
                _normalizedStatus(result.status) ==
                    'verified' ||
                _normalizedStatus(result.status) ==
                    'available',
          )
          .length;

  // ============================================================
  // INITIALIZATION
  // ============================================================

  Future<void> initialize() async {
    if (_initialized) {
      if (isAuthenticated &&
          !_hasLoaded &&
          !_isLoading &&
          !_isRefreshing) {
        await load();
      }

      return;
    }

    _initialized = true;

    // AuthService.addListener immediately invokes
    // the listener, therefore seed the state first.
    _authState = authService.state;

    authService.addListener(
      _onAuthStateChanged,
    );

    if (isAuthenticated) {
      await load();
    } else {
      _clearPrivateState(
        notify: true,
      );
    }
  }

  // ============================================================
  // AUTH STATE
  // ============================================================

  void _onAuthStateChanged(
    AuthState state,
  ) {
    final previous =
        _authState;

    final wasAuthenticated =
        previous?.isAuthenticated ??
        false;

    final previousPatientId =
        previous?.patientId;

    _authState = state;

    // Authentication is still being resolved.
    if (state.status ==
        AuthStatus.checking) {
      notifyListeners();
      return;
    }

    // ----------------------------------------------------------
    // LOGGED OUT
    // ----------------------------------------------------------

    if (!state.isAuthenticated) {
      _requestVersion++;

      _clearPrivateState(
        notify: true,
      );

      return;
    }

    // ----------------------------------------------------------
    // PATIENT / ACCOUNT CHANGED
    // ----------------------------------------------------------

    final patientChanged =
        wasAuthenticated &&
        previousPatientId !=
            state.patientId;

    if (!wasAuthenticated ||
        patientChanged) {
      _requestVersion++;

      _results =
          const <HealthLabResult>[];

      _selectedResult = null;

      _errorMessage = null;

      _hasLoaded = false;

      _isLoading = false;
      _isRefreshing = false;

      _searchQuery = '';

      _filter =
          LaboratoryFilter.all;

      notifyListeners();

      unawaited(
        load(),
      );

      return;
    }

    notifyListeners();
  }

  // ============================================================
  // LOAD
  // ============================================================

  Future<void> load() async {
    if (!isAuthenticated) {
      _clearPrivateState(
        notify: true,
      );

      return;
    }

    if (_isLoading ||
        _isRefreshing) {
      return;
    }

    await _fetch(
      refreshing: false,
    );
  }

  // ============================================================
  // REFRESH
  // ============================================================

  Future<void> refresh() async {
    if (!isAuthenticated) {
      _clearPrivateState(
        notify: true,
      );

      return;
    }

    if (_isLoading ||
        _isRefreshing) {
      return;
    }

    await _fetch(
      refreshing: true,
    );
  }

  // ============================================================
  // FETCH REAL HEALTH DATA
  // ============================================================

  Future<void> _fetch({
    required bool refreshing,
  }) async {
    final version =
        ++_requestVersion;

    if (refreshing) {
      _isRefreshing = true;
    } else {
      _isLoading = true;
    }

    _errorMessage = null;

    notifyListeners();

    try {
      final response =
          await apiClient.get<
              Map<String, dynamic>>(
        '/patients/me/health',
        dataParser: (
          dynamic json,
        ) {
          if (json
              is Map<String, dynamic>) {
            return json;
          }

          if (json is Map) {
            return Map<String, dynamic>.from(
              json,
            );
          }

          return <String, dynamic>{};
        },
      );

      if (version !=
              _requestVersion ||
          !isAuthenticated) {
        return;
      }

      final payload =
          response.data;

      if (payload == null ||
          payload.isEmpty) {
        _results =
            const <HealthLabResult>[];

        _hasLoaded = true;

        _errorMessage = null;

        _selectedResult = null;

        return;
      }

      // Parse the same production health model
      // used by the My Health feature.
      final health =
          HealthOverview.fromJson(
        payload,
      );

      final incomingResults =
          List<HealthLabResult>.from(
        health.labResults,
      );

      // Sort newest first when dates are available.
      incomingResults.sort(
        _compareNewestFirst,
      );

      _results =
          List<HealthLabResult>.unmodifiable(
        incomingResults,
      );

      _hasLoaded = true;

      _errorMessage = null;

      // Preserve selected result only when
      // it still exists in the refreshed dataset.
      if (_selectedResult != null) {
        final selectedId =
            _resultId(
          _selectedResult!,
        );

        if (selectedId != null) {
          HealthLabResult? updated;

          for (final item
              in _results) {
            if (_resultId(item) ==
                selectedId) {
              updated = item;
              break;
            }
          }

          _selectedResult =
              updated;
        }
      }
    } on ApiException catch (e) {
      if (version !=
              _requestVersion ||
          !isAuthenticated) {
        return;
      }

      _hasLoaded = true;

      final message =
          e.message.trim();

      _errorMessage =
          message.isNotEmpty
              ? message
              : 'Unable to load your laboratory results.';
    } catch (_) {
      if (version !=
              _requestVersion ||
          !isAuthenticated) {
        return;
      }

      _hasLoaded = true;

      _errorMessage =
          'Unable to load your laboratory results. Please try again.';
    } finally {
      if (version ==
          _requestVersion) {
        _isLoading = false;
        _isRefreshing = false;

        notifyListeners();
      }
    }
  }

  // ============================================================
  // SEARCH
  // ============================================================

  void setSearchQuery(
    String value,
  ) {
    final normalized =
        value.trim();

    if (_searchQuery ==
        normalized) {
      return;
    }

    _searchQuery =
        normalized;

    notifyListeners();
  }

  void clearSearch() {
    if (_searchQuery
        .isEmpty) {
      return;
    }

    _searchQuery = '';

    notifyListeners();
  }

  String get searchQuery =>
      _searchQuery;

  bool get hasSearch =>
      _searchQuery.isNotEmpty;

  // ============================================================
  // FILTER
  // ============================================================

  LaboratoryFilter get filter =>
      _filter;

  void setFilter(
    LaboratoryFilter value,
  ) {
    if (_filter ==
        value) {
      return;
    }

    _filter = value;

    notifyListeners();
  }

  void showAll() {
    setFilter(
      LaboratoryFilter.all,
    );
  }

  void showAvailable() {
    setFilter(
      LaboratoryFilter.available,
    );
  }

  void showPending() {
    setFilter(
      LaboratoryFilter.pending,
    );
  }

  void showCritical() {
    setFilter(
      LaboratoryFilter.critical,
    );
  }

  // ============================================================
  // SELECTION
  // ============================================================

  void selectResult(
    HealthLabResult? result,
  ) {
    _selectedResult =
        result;

    notifyListeners();
  }

  void clearSelection() {
    if (_selectedResult ==
        null) {
      return;
    }

    _selectedResult = null;

    notifyListeners();
  }

  // ============================================================
  // LOOKUP
  // ============================================================

  HealthLabResult? findResultById(
    String? id,
  ) {
    if (id == null ||
        id.trim().isEmpty) {
      return null;
    }

    final normalized =
        id.trim();

    for (final result
        in _results) {
      if (_resultId(result) ==
          normalized) {
        return result;
      }
    }

    return null;
  }

  // ============================================================
  // PRIVATE STATE CLEARING
  // ============================================================

  void _clearPrivateState({
    required bool notify,
  }) {
    _results =
        const <HealthLabResult>[];

    _selectedResult = null;

    _errorMessage = null;

    _hasLoaded = false;

    _isLoading = false;
    _isRefreshing = false;

    _searchQuery = '';

    _filter =
        LaboratoryFilter.all;

    if (notify) {
      notifyListeners();
    }
  }

  // ============================================================
  // STATUS HELPERS
  // ============================================================

  bool _isAvailable(
    HealthLabResult result,
  ) {
    if (result.critical) {
      return true;
    }

    final status =
        _normalizedStatus(
      result.status,
    );

    return const {
      'final',
      'completed',
      'complete',
      'verified',
      'available',
      'released',
      'resulted',
    }.contains(status);
  }

  bool _isPending(
    HealthLabResult result,
  ) {
    final status =
        _normalizedStatus(
      result.status,
    );

    if (status.isEmpty) {
      return !result.critical &&
          result.value.trim().isEmpty;
    }

    return const {
      'pending',
      'ordered',
      'order',
      'preliminary',
      'in_progress',
      'in-progress',
      'processing',
      'received',
      'collected',
    }.contains(status);
  }

  static String _normalizedStatus(
    String value,
  ) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(' ', '_');
  }

  // ============================================================
  // RESULT IDENTIFICATION
  // ============================================================

  String? _resultId(
    HealthLabResult result,
  ) {
    final raw =
        result.raw;

    return _firstString(
      raw,
      const [
        'id',
        'result_id',
        'resultId',
        'lab_result_id',
        'labResultId',
      ],
    );
  }

  // ============================================================
  // SORTING
  // ============================================================

  static int _compareNewestFirst(
    HealthLabResult a,
    HealthLabResult b,
  ) {
    final aDate =
        _parseDate(
      a.raw,
      const [
        'resulted_at',
        'resultedAt',
        'verified_at',
        'verifiedAt',
        'created_at',
        'createdAt',
      ],
    );

    final bDate =
        _parseDate(
      b.raw,
      const [
        'resulted_at',
        'resultedAt',
        'verified_at',
        'verifiedAt',
        'created_at',
        'createdAt',
      ],
    );

    if (aDate == null &&
        bDate == null) {
      return 0;
    }

    if (aDate == null) {
      return 1;
    }

    if (bDate == null) {
      return -1;
    }

    return bDate.compareTo(
      aDate,
    );
  }

  // ============================================================
  // SAFE JSON HELPERS
  // ============================================================

  static String? _string(
    dynamic value,
  ) {
    if (value == null) {
      return null;
    }

    final result =
        value.toString().trim();

    return result.isEmpty
        ? null
        : result;
  }

  static String? _firstString(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    for (final key in keys) {
      final value =
          _string(json[key]);

      if (value != null) {
        return value;
      }
    }

    return null;
  }

  static DateTime? _parseDate(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    final value =
        _firstString(
      json,
      keys,
    );

    if (value == null) {
      return null;
    }

    return DateTime.tryParse(
      value,
    )?.toLocal();
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    if (_initialized) {
      authService.removeListener(
        _onAuthStateChanged,
      );
    }

    _requestVersion++;

    _results =
        const <HealthLabResult>[];

    _selectedResult = null;

    super.dispose();
  }
}

/// ============================================================
/// LABORATORY FILTER
/// ============================================================

enum LaboratoryFilter {
  all,
  available,
  pending,
  critical,
}