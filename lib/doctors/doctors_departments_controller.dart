import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import 'doctors_departments_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// DOCTORS & DEPARTMENTS CONTROLLER — PRODUCTION
/// ============================================================
///
/// Real backend sources:
///   GET /staff
///   GET /departments
///
/// The backend currently exposes doctors through hms.staff.
/// A staff member is treated as a doctor when their professional
/// title identifies a clinical doctor/physician role.
///
/// No fake doctors, departments, ratings, availability or images
/// are created here.
/// ============================================================
class DoctorsDepartmentsController extends ChangeNotifier {
  final ApiClient apiClient;
  final AuthService authService;

  DoctorsDepartmentsController({
    ApiClient? apiClient,
    AuthService? authService,
  })  : apiClient = apiClient ?? AppServices.apiClient,
        authService = authService ?? AppServices.authService;

  AuthState? _authState;
  bool _initialized = false;
  bool _isLoading = false;
  bool _isRefreshing = false;
  bool _hasLoaded = false;

  String? _errorMessage;
  String? _doctorErrorMessage;
  String? _departmentErrorMessage;

  List<HospitalDoctor> _doctors = const [];
  List<HospitalDepartment> _departments = const [];

  String _searchQuery = '';
  String? _selectedDepartmentId;

  int _requestVersion = 0;

  AuthState get authState => _authState ?? authService.state;

  bool get isAuthenticated => authState.isAuthenticated;
  bool get isCheckingAuth => authState.status == AuthStatus.checking;
  bool get isLoading => _isLoading;
  bool get isRefreshing => _isRefreshing;
  bool get hasLoaded => _hasLoaded;

  String? get errorMessage => _errorMessage;
  String? get doctorErrorMessage => _doctorErrorMessage;
  String? get departmentErrorMessage => _departmentErrorMessage;

  bool get hasError =>
      _errorMessage != null && _errorMessage!.trim().isNotEmpty;

  bool get hasDoctorsError =>
      _doctorErrorMessage != null &&
      _doctorErrorMessage!.trim().isNotEmpty;

  bool get hasDepartmentsError =>
      _departmentErrorMessage != null &&
      _departmentErrorMessage!.trim().isNotEmpty;

  List<HospitalDoctor> get doctors => List.unmodifiable(_doctors);
  List<HospitalDepartment> get departments => List.unmodifiable(_departments);

  String get searchQuery => _searchQuery;
  String? get selectedDepartmentId => _selectedDepartmentId;

  List<HospitalDoctor> get filteredDoctors {
    final query = _searchQuery.trim().toLowerCase();
    final departmentId = _selectedDepartmentId;

    Iterable<HospitalDoctor> result = _doctors;

    if (departmentId != null && departmentId.isNotEmpty) {
      result = result.where(
        (doctor) => doctor.departmentIds.contains(departmentId),
      );
    }

    if (query.isNotEmpty) {
      result = result.where(
        (doctor) => doctor.matches(query),
      );
    }

    return List.unmodifiable(result);
  }

  List<HospitalDepartment> get filteredDepartments {
    final query = _searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return departments;
    }

    return List.unmodifiable(
      _departments.where((department) => department.matches(query)),
    );
  }

  HospitalDepartment? departmentById(String? id) {
    if (id == null || id.isEmpty) return null;

    for (final department in _departments) {
      if (department.id == id) return department;
    }

    return null;
  }

  /// Call once from DoctorsDepartmentsPage.initState().
  Future<void> initialize() async {
    if (_initialized) {
      if (isAuthenticated && !_hasLoaded && !_isLoading) {
        await load();
      }
      return;
    }

    _initialized = true;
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
    final previousUserId = previous?.userId;

    _authState = state;

    if (state.status == AuthStatus.checking) {
      notifyListeners();
      return;
    }

    if (!state.isAuthenticated) {
      _requestVersion++;
      _clearPrivateState(notify: true);
      return;
    }

    final accountChanged =
        wasAuthenticated && previousUserId != state.userId;

    if (!wasAuthenticated || accountChanged) {
      _requestVersion++;
      _doctors = const [];
      _departments = const [];
      _searchQuery = '';
      _selectedDepartmentId = null;
      _errorMessage = null;
      _doctorErrorMessage = null;
      _departmentErrorMessage = null;
      _hasLoaded = false;
      _isLoading = false;
      _isRefreshing = false;

      notifyListeners();
      unawaited(load());
      return;
    }

    notifyListeners();
  }

  Future<void> load() async {
    if (!isAuthenticated) {
      _clearPrivateState(notify: true);
      return;
    }

    if (_isLoading || _isRefreshing) return;

    await _fetch(refreshing: false);
  }

  Future<void> refresh() async {
    if (!isAuthenticated) {
      _clearPrivateState(notify: true);
      return;
    }

    if (_isLoading || _isRefreshing) return;

    await _fetch(refreshing: true);
  }

  Future<void> _fetch({required bool refreshing}) async {
    final version = ++_requestVersion;

    if (refreshing) {
      _isRefreshing = true;
    } else {
      _isLoading = true;
    }

    _errorMessage = null;
    _doctorErrorMessage = null;
    _departmentErrorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait<_EndpointResult>([
        _loadDoctors(),
        _loadDepartments(),
      ]);

      if (version != _requestVersion || !isAuthenticated) return;

      HospitalEndpointError? firstError;

      for (final result in results) {
        if (result.kind == _EndpointKind.doctors) {
          if (result.errorMessage == null) {
            _doctors = result.doctors;
          } else {
            _doctorErrorMessage = result.errorMessage;
            firstError ??= HospitalEndpointError(result.errorMessage!);
          }
        } else {
          if (result.errorMessage == null) {
            _departments = result.departments;
          } else {
            _departmentErrorMessage = result.errorMessage;
            firstError ??= HospitalEndpointError(result.errorMessage!);
          }
        }
      }

      if (_selectedDepartmentId != null &&
          !_departments.any((d) => d.id == _selectedDepartmentId)) {
        _selectedDepartmentId = null;
      }

      _errorMessage = firstError?.message;
      _hasLoaded = true;
    } catch (_) {
      if (version == _requestVersion && isAuthenticated) {
        _errorMessage = 'Unable to load doctors and departments.';
        _hasLoaded = true;
      }
    } finally {
      if (version == _requestVersion) {
        _isLoading = false;
        _isRefreshing = false;
        notifyListeners();
      }
    }
  }

  /// Clinics and their doctors from the patient address. The staff list
  /// (/staff, /departments) is for hospital staff and refuses patients.
  Future<List<Map<String, dynamic>>>? _clinics;

  Future<List<Map<String, dynamic>>> _bookingOptions() {
    return _clinics ??= apiClient
        .get<List<dynamic>>(
          '/patients/me/booking-options',
          dataParser: (json) => _asDynamicList(json),
        )
        .then((response) => (response.data ?? const <dynamic>[])
            .whereType<Map>()
            .map((m) => Map<String, dynamic>.from(m))
            .toList())
        .whenComplete(() => Future<void>.delayed(const Duration(seconds: 1), () => _clinics = null));
  }

  Future<_EndpointResult> _loadDoctors() async {
    try {
      final clinics = await _bookingOptions();
      final byId = <String, Map<String, dynamic>>{};
      for (final clinic in clinics) {
        final list = clinic['doctors'];
        if (list is! List) continue;
        for (final d in list.whereType<Map>()) {
          final id = '${d['id'] ?? ''}';
          if (id.isEmpty) continue;
          final entry = byId.putIfAbsent(id, () => {
                'id': id,
                'displayName': d['name'],
                'professionalTitle': d['title'] ?? 'Doctor',
                'employmentStatus': 'active',
                'departmentIds': <String>[],
              });
          (entry['departmentIds'] as List<String>).add('${clinic['id']}');
        }
      }
      final doctors = byId.values.map(HospitalDoctor.fromJson).toList();

      doctors.sort(_doctorComparator);

      return _EndpointResult.doctors(doctors);
    } on ApiException catch (e) {
      return _EndpointResult.error(
        _EndpointKind.doctors,
        _friendlyApiMessage(e, 'Unable to load doctors.'),
      );
    } catch (_) {
      return _EndpointResult.error(
        _EndpointKind.doctors,
        'Unable to load doctors.',
      );
    }
  }

  Future<_EndpointResult> _loadDepartments() async {
    try {
      final clinics = await _bookingOptions();
      final departments = <HospitalDepartment>[
        for (final c in clinics)
          HospitalDepartment.fromJson({
            'id': c['id'],
            'name': c['name'],
            'description': c['facility'],
            'active': true,
          }),
      ];

      departments.sort(_departmentComparator);

      return _EndpointResult.departments(departments);
    } on ApiException catch (e) {
      return _EndpointResult.error(
        _EndpointKind.departments,
        _friendlyApiMessage(e, 'Unable to load departments.'),
      );
    } catch (_) {
      return _EndpointResult.error(
        _EndpointKind.departments,
        'Unable to load departments.',
      );
    }
  }

  void setSearchQuery(String value) {
    final normalized = value.trimLeft();
    if (_searchQuery == normalized) return;

    _searchQuery = normalized;
    notifyListeners();
  }

  void clearSearch() {
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    notifyListeners();
  }

  void selectDepartment(String? departmentId) {
    if (departmentId != null &&
        !_departments.any((department) => department.id == departmentId)) {
      return;
    }

    if (_selectedDepartmentId == departmentId) return;

    _selectedDepartmentId = departmentId;
    notifyListeners();
  }

  void clearDepartmentFilter() {
    selectDepartment(null);
  }

  void filterByDepartment(HospitalDepartment department) {
    selectDepartment(department.id);
  }

  void _clearPrivateState({required bool notify}) {
    _doctors = const [];
    _departments = const [];
    _searchQuery = '';
    _selectedDepartmentId = null;
    _errorMessage = null;
    _doctorErrorMessage = null;
    _departmentErrorMessage = null;
    _hasLoaded = false;
    _isLoading = false;
    _isRefreshing = false;

    if (notify) notifyListeners();
  }

  @override
  void dispose() {
    authService.removeListener(_onAuthStateChanged);
    super.dispose();
  }

  static List<dynamic> _asDynamicList(dynamic json) {
    if (json is List) return List<dynamic>.from(json);
    return const <dynamic>[];
  }

  static String _friendlyApiMessage(ApiException error, String fallback) {
    final message = error.message.trim();
    return message.isNotEmpty ? message : fallback;
  }

  static int _doctorComparator(HospitalDoctor a, HospitalDoctor b) {
    final aName = a.displayName.toLowerCase();
    final bName = b.displayName.toLowerCase();
    return aName.compareTo(bName);
  }

  static int _departmentComparator(
    HospitalDepartment a,
    HospitalDepartment b,
  ) {
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  }
}

class HospitalEndpointError {
  final String message;
  const HospitalEndpointError(this.message);
}

enum _EndpointKind { doctors, departments }

class _EndpointResult {
  final _EndpointKind kind;
  final List<HospitalDoctor> doctors;
  final List<HospitalDepartment> departments;
  final String? errorMessage;

  const _EndpointResult._({
    required this.kind,
    this.doctors = const [],
    this.departments = const [],
    this.errorMessage,
  });

  factory _EndpointResult.doctors(List<HospitalDoctor> value) =>
      _EndpointResult._(
        kind: _EndpointKind.doctors,
        doctors: value,
      );

  factory _EndpointResult.departments(List<HospitalDepartment> value) =>
      _EndpointResult._(
        kind: _EndpointKind.departments,
        departments: value,
      );

  factory _EndpointResult.error(
    _EndpointKind kind,
    String message,
  ) =>
      _EndpointResult._(
        kind: kind,
        errorMessage: message,
      );
}
