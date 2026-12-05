import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import 'medications_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// MEDICATIONS CONTROLLER — PRODUCTION
/// ============================================================
///
/// Responsibilities:
///
/// • Observe the shared authentication session.
/// • Never expose private medication data while signed out.
/// • Load medications from the authenticated patient's real
///   health endpoint.
/// • Separate active/current prescriptions from historical ones.
/// • Never create fake/demo medication records.
/// • Protect against stale network responses.
/// • Clear private medication data immediately on logout.
/// • Handle initial loading, refresh, errors and empty states.
/// • Expose medication statistics for the UI.
/// • Support medication filtering/search locally.
/// • Support selecting a medication for details.
/// • Remain compatible with the shared AppServices architecture.
///
/// Primary backend source:
///
///     GET /patients/me/health
///
/// Backend medication source:
///
///     hms.medication_requests
///     JOIN hms.medications
///
/// The backend schema contains fields such as:
/// status, intent, priority, dose_text, dose_quantity,
/// dose_unit, route, frequency_text, frequency_per_day,
/// duration_days, quantity_prescribed, refills_allowed,
/// start_at, end_at, as_needed, instructions, reason,
/// authored_at and discontinued_at.
/// ============================================================

class MedicationsController extends ChangeNotifier {
  // ============================================================
  // DEPENDENCIES
  // ============================================================

  final ApiClient apiClient;
  final AuthService authService;

  MedicationsController({
    ApiClient? apiClient,
    AuthService? authService,
  })  : apiClient = apiClient ?? AppServices.apiClient,
        authService = authService ?? AppServices.authService;

  // ============================================================
  // PRIVATE STATE
  // ============================================================

  MedicationsData? _data;

  AuthState? _authState;

  bool _initialized = false;

  bool _isLoading = false;
  bool _isRefreshing = false;
  bool _hasLoaded = false;

  String? _errorMessage;

  String _searchQuery = '';

  MedicationFilter _filter = MedicationFilter.all;

  HealthMedication? _selectedMedication;

  /// Incremented whenever:
  ///
  /// • authentication changes
  /// • patient changes
  /// • a new request starts
  ///
  /// This prevents old requests from overwriting newer data.
  int _requestVersion = 0;

  // ============================================================
  // PUBLIC GETTERS
  // ============================================================

  MedicationsData? get data => _data;

  AuthState get authState =>
      _authState ?? authService.state;

  bool get isAuthenticated =>
      authState.isAuthenticated;

  bool get isCheckingAuth =>
      authState.status == AuthStatus.checking;

  bool get isLoading =>
      _isLoading;

  bool get isRefreshing =>
      _isRefreshing;

  bool get hasLoaded =>
      _hasLoaded;

  bool get hasData =>
      _data != null;

  String? get errorMessage =>
      _errorMessage;

  bool get hasError =>
      _errorMessage != null &&
      _errorMessage!.trim().isNotEmpty;

  String? get patientId =>
      _data?.patientId ??
      authState.patientId;

  String get searchQuery =>
      _searchQuery;

  MedicationFilter get filter =>
      _filter;

  HealthMedication? get selectedMedication =>
      _selectedMedication;

  // ============================================================
  // RAW MEDICATION COLLECTIONS
  // ============================================================

  List<HealthMedication> get allMedications =>
      _data?.allMedications ??
      const <HealthMedication>[];

  List<HealthMedication> get activeMedications =>
      _data?.activeMedications ??
      const <HealthMedication>[];

  List<HealthMedication> get previousMedications =>
      _data?.previousMedications ??
      const <HealthMedication>[];

  // ============================================================
  // FILTERED MEDICATIONS
  // ============================================================

  List<HealthMedication> get visibleMedications {
    Iterable<HealthMedication> result;

    switch (_filter) {
      case MedicationFilter.all:
        result = allMedications;
        break;

      case MedicationFilter.active:
        result = activeMedications;
        break;

      case MedicationFilter.previous:
        result = previousMedications;
        break;
    }

    final query = _searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return List<HealthMedication>.unmodifiable(
        result,
      );
    }

    result = result.where(
      (medication) {
        final values = <String?>[
          medication.medicationName,
          medication.genericName,
          medication.brandName,
          medication.strength,
          medication.dosageForm,
          medication.route,
          medication.frequencyText,
          medication.doseText,
          medication.doseUnit,
          medication.instructions,
          medication.reason,
          medication.prescriptionNumber,
          medication.status,
        ];

        return values.any(
          (value) =>
              value != null &&
              value.toLowerCase().contains(query),
        );
      },
    );

    return List<HealthMedication>.unmodifiable(
      result,
    );
  }

  // ============================================================
  // STATISTICS
  // ============================================================

  int get totalCount =>
      allMedications.length;

  int get activeCount =>
      activeMedications.length;

  int get previousCount =>
      previousMedications.length;

  int get asNeededCount =>
      allMedications
          .where(
            (medication) =>
                medication.asNeeded,
          )
          .length;

  int get medicationsWithRefills =>
      activeMedications
          .where(
            (medication) =>
                (medication.refillsAllowed ?? 0) > 0,
          )
          .length;

  // ============================================================
  // INITIALIZATION
  // ============================================================

  /// Call once from MedicationsPage.initState().
  Future<void> initialize() async {
    if (_initialized) {
      if (isAuthenticated &&
          _data == null &&
          !_isLoading &&
          !_isRefreshing) {
        await load();
      }

      return;
    }

    _initialized = true;

    // Important:
    //
    // AuthService.addListener() immediately invokes the
    // listener, so seed the state before registering.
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

    // ----------------------------------------------------------
    // AUTH CHECKING
    // ----------------------------------------------------------

    if (state.status ==
        AuthStatus.checking) {
      notifyListeners();
      return;
    }

    // ----------------------------------------------------------
    // LOGGED OUT
    // ----------------------------------------------------------

    if (!state.isAuthenticated) {
      // Invalidate all outstanding requests.
      _requestVersion++;

      _clearPrivateState(
        notify: true,
      );

      return;
    }

    // ----------------------------------------------------------
    // ACCOUNT/PATIENT CHANGED
    // ----------------------------------------------------------

    final accountChanged =
        wasAuthenticated &&
        previousPatientId !=
            state.patientId;

    if (!wasAuthenticated ||
        accountChanged) {
      // Never allow the previous patient's
      // private medication information to remain visible.
      _requestVersion++;

      _data = null;
      _selectedMedication = null;
      _errorMessage = null;
      _hasLoaded = false;
      _isLoading = false;
      _isRefreshing = false;

      _searchQuery = '';
      _filter = MedicationFilter.all;

      notifyListeners();

      unawaited(
        load(),
      );

      return;
    }

    notifyListeners();
  }

  // ============================================================
  // INITIAL LOAD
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
  // FETCH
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
      // --------------------------------------------------------
      // REAL BACKEND REQUEST
      // --------------------------------------------------------
      //
      // Do NOT call /medications here.
      //
      // /medications is the hospital medication catalog.
      //
      // /patients/me/health returns this patient's medication
      // requests/prescriptions.
      //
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

      // --------------------------------------------------------
      // STALE REQUEST PROTECTION
      // --------------------------------------------------------

      if (version !=
              _requestVersion ||
          !isAuthenticated) {
        return;
      }

      final payload =
          response.data;

      // --------------------------------------------------------
      // EMPTY RESPONSE
      // --------------------------------------------------------

      if (payload == null ||
          payload.isEmpty) {
        _data = MedicationsData.empty(
          patientId:
              authState.patientId,
        );

        _hasLoaded = true;
        _errorMessage = null;

        return;
      }

      // --------------------------------------------------------
      // PARSE HEALTH PAYLOAD
      // --------------------------------------------------------

      final health =
          HealthMedicationPayload.fromJson(
        payload,
      );

      // --------------------------------------------------------
      // BUILD MEDICATION DATA
      // --------------------------------------------------------

      _data =
          MedicationsData.fromHealth(
        health,
      );

      _hasLoaded = true;
      _errorMessage = null;

      // Selected medication may no longer exist
      // after refresh.
      if (_selectedMedication !=
          null) {
        final selectedId =
            _selectedMedication!.id;

        final updated =
            _data!.allMedications
                .where(
                  (item) =>
                      item.id ==
                      selectedId,
                )
                .toList();

        _selectedMedication =
            updated.isEmpty
                ? null
                : updated.first;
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
              : 'Unable to load your medications.';
    } catch (_) {
      if (version !=
              _requestVersion ||
          !isAuthenticated) {
        return;
      }

      _hasLoaded = true;

      _errorMessage =
          'Unable to load your medications. Please try again.';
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
  // AUTH NAVIGATION SYNC
  // ============================================================

  /// Useful after returning from the login/authentication route.
  ///
  /// Usually the AuthService listener handles this automatically,
  /// but this method is useful when the page remains mounted.
  Future<void> syncAfterAuthNavigation() async {
    _authState =
        authService.state;

    if (isAuthenticated &&
        _data == null &&
        !_isLoading &&
        !_isRefreshing) {
      await load();
    } else {
      notifyListeners();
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

  // ============================================================
  // FILTER
  // ============================================================

  void setFilter(
    MedicationFilter value,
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
      MedicationFilter.all,
    );
  }

  void showActive() {
    setFilter(
      MedicationFilter.active,
    );
  }

  void showPrevious() {
    setFilter(
      MedicationFilter.previous,
    );
  }

  // ============================================================
  // SELECTION
  // ============================================================

  void selectMedication(
    HealthMedication? medication,
  ) {
    _selectedMedication =
        medication;

    notifyListeners();
  }

  void clearSelection() {
    if (_selectedMedication ==
        null) {
      return;
    }

    _selectedMedication =
        null;

    notifyListeners();
  }

  // ============================================================
  // LOOKUP
  // ============================================================

  HealthMedication?
      findMedicationById(
    String? id,
  ) {
    if (id == null ||
        id.trim().isEmpty) {
      return null;
    }

    for (final medication
        in allMedications) {
      if (medication.id ==
          id) {
        return medication;
      }
    }

    return null;
  }

  HealthMedication?
      findMedicationByPrescriptionNumber(
    String? prescriptionNumber,
  ) {
    if (prescriptionNumber ==
            null ||
        prescriptionNumber
            .trim()
            .isEmpty) {
      return null;
    }

    final normalized =
        prescriptionNumber
            .trim()
            .toLowerCase();

    for (final medication
        in allMedications) {
      final number =
          medication
              .prescriptionNumber;

      if (number != null &&
          number
              .trim()
              .toLowerCase() ==
              normalized) {
        return medication;
      }
    }

    return null;
  }

  // ============================================================
  // CURRENT MEDICATION HELPERS
  // ============================================================

  HealthMedication?
      get firstActiveMedication {
    if (activeMedications
        .isEmpty) {
      return null;
    }

    return activeMedications
        .first;
  }

  HealthMedication?
      get latestMedication {
    if (allMedications
        .isEmpty) {
      return null;
    }

    final medications =
        List<HealthMedication>.from(
      allMedications,
    );

    medications.sort(
      (
        a,
        b,
      ) {
        final aDate =
            a.authoredAt ??
                DateTime(1900);

        final bDate =
            b.authoredAt ??
                DateTime(1900);

        return bDate.compareTo(
          aDate,
        );
      },
    );

    return medications
        .first;
  }

  // ============================================================
  // ERROR MANAGEMENT
  // ============================================================

  void clearError() {
    if (_errorMessage ==
        null) {
      return;
    }

    _errorMessage =
        null;

    notifyListeners();
  }

  // ============================================================
  // RESET FILTERS
  // ============================================================

  void resetView() {
    var changed = false;

    if (_searchQuery
        .isNotEmpty) {
      _searchQuery = '';
      changed = true;
    }

    if (_filter !=
        MedicationFilter.all) {
      _filter =
          MedicationFilter.all;
      changed = true;
    }

    if (changed) {
      notifyListeners();
    }
  }

  // ============================================================
  // PRIVATE STATE CLEAR
  // ============================================================

  void _clearPrivateState({
    required bool notify,
  }) {
    _data = null;

    _selectedMedication =
        null;

    _errorMessage = null;

    _hasLoaded = false;

    _isLoading = false;

    _isRefreshing = false;

    _searchQuery = '';

    _filter =
        MedicationFilter.all;

    if (notify) {
      notifyListeners();
    }
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    // Invalidate all outstanding network operations.
    _requestVersion++;

    authService.removeListener(
      _onAuthStateChanged,
    );

    super.dispose();
  }
}


/// ============================================================
/// MEDICATION FILTER
/// ============================================================

enum MedicationFilter {
  all,
  active,
  previous,
}


/// ============================================================
/// MEDICATIONS DATA
/// ============================================================
///
/// Presentation-ready aggregate built from the real health
/// endpoint.
///
/// No fake records are generated.
/// ============================================================

@immutable
class MedicationsData {
  final String patientId;

  final List<HealthMedication>
      allMedications;

  final List<HealthMedication>
      activeMedications;

  final List<HealthMedication>
      previousMedications;

  const MedicationsData({
    required this.patientId,
    this.allMedications =
        const <HealthMedication>[],
    this.activeMedications =
        const <HealthMedication>[],
    this.previousMedications =
        const <HealthMedication>[],
  });

  factory MedicationsData.empty({
    String? patientId,
  }) {
    return MedicationsData(
      patientId:
          patientId ?? '',
    );
  }

  factory MedicationsData.fromHealth(
    HealthMedicationPayload payload,
  ) {
    final all =
        List<HealthMedication>.from(
      payload.medications,
    );

    // ----------------------------------------------------------
    // Remove malformed records without creating replacements.
    // ----------------------------------------------------------

    all.removeWhere(
      (medication) =>
          medication.id
              .trim()
              .isEmpty,
    );

    // ----------------------------------------------------------
    // Sort newest prescriptions first.
    // ----------------------------------------------------------

    all.sort(
      (
        a,
        b,
      ) {
        final aDate =
            a.authoredAt ??
                a.startAt ??
                DateTime(1900);

        final bDate =
            b.authoredAt ??
                b.startAt ??
                DateTime(1900);

        return bDate.compareTo(
          aDate,
        );
      },
    );

    final active =
        all.where(
          _isActiveMedication,
        ).toList();

    final previous =
        all.where(
          (medication) =>
              !_isActiveMedication(
            medication,
          ),
        ).toList();

    return MedicationsData(
      patientId:
          payload.patientId,
      allMedications:
          List.unmodifiable(
        all,
      ),
      activeMedications:
          List.unmodifiable(
        active,
      ),
      previousMedications:
          List.unmodifiable(
        previous,
      ),
    );
  }
}


/// ============================================================
/// HEALTH MEDICATION PAYLOAD
/// ============================================================
///
/// Small adapter around the existing HealthMedication model.
///
/// The health endpoint already returns:
///
/// {
///   patientId,
///   medications: [...]
/// }
///
/// We intentionally do not duplicate HealthMedication itself.
/// ============================================================

@immutable
class HealthMedicationPayload {
  final String patientId;

  final List<HealthMedication>
      medications;

  const HealthMedicationPayload({
    required this.patientId,
    this.medications =
        const <HealthMedication>[],
  });

  factory HealthMedicationPayload.fromJson(
    Map<String, dynamic> json,
  ) {
    final patientId =
        _readString(
              json['patientId'],
            ) ??
            _readString(
              json['patient_id'],
            ) ??
            '';

    final raw =
        json['medications'];

    final medications =
        <HealthMedication>[];

    if (raw is List) {
      for (final item in raw) {
        if (item
            is Map) {
          try {
            medications.add(
              HealthMedication.fromJson(
                Map<String, dynamic>.from(
                  item,
                ),
              ),
            );
          } catch (_) {
            // Ignore only malformed individual records.
            //
            // We never fabricate a replacement record.
          }
        }
      }
    }

    return HealthMedicationPayload(
      patientId: patientId,
      medications:
          List.unmodifiable(
        medications,
      ),
    );
  }
}


/// ============================================================
/// ACTIVE MEDICATION LOGIC
/// ============================================================
///
/// The database uses a status field and also supports
/// discontinued_at.
///
/// Current medication means:
///
/// • not explicitly discontinued
/// • status is not a terminal/inactive status
///
/// This deliberately accepts several possible status values
/// because the backend schema stores status as text.
/// ============================================================

bool _isActiveMedication(
  HealthMedication medication,
) {
  final status =
      medication.status
          ?.trim()
          .toLowerCase();

  // Explicit discontinuation always wins.
  if (medication.discontinuedAt !=
      null) {
    return false;
  }

  // If an end date exists and it is already
  // in the past, treat the prescription as historical.
  final endAt =
      medication.endAt;

  if (endAt != null &&
      endAt.isBefore(
        DateTime.now(),
      )) {
    return false;
  }

  // Missing status should not automatically mean
  // "inactive". If the record has not ended/discontinued,
  // it can still be displayed as current.
  if (status == null ||
      status.isEmpty) {
    return true;
  }

  const inactiveStatuses =
      <String>{
    'discontinued',
    'cancelled',
    'canceled',
    'stopped',
    'completed',
    'expired',
    'inactive',
    'entered-in-error',
    'entered_in_error',
    'void',
  };

  if (inactiveStatuses
      .contains(status)) {
    return false;
  }

  const activeStatuses =
      <String>{
    'active',
    'approved',
    'confirmed',
    'ordered',
    'order',
    'in-progress',
    'in_progress',
    'ongoing',
    'current',
  };

  if (activeStatuses
      .contains(status)) {
    return true;
  }

  // Unknown status:
  //
  // Do not throw away real clinical data simply because a new
  // backend status was introduced.
  //
  // If it is not explicitly terminal and has not ended,
  // keep it visible as current.
  return true;
}


/// ============================================================
/// SAFE STRING HELPER
/// ============================================================

String? _readString(
  dynamic value,
) {
  if (value == null) {
    return null;
  }

  final text =
      value.toString().trim();

  if (text.isEmpty) {
    return null;
  }

  return text;
}