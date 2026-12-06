import 'package:flutter/foundation.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'appointments_models.dart';

/// ============================================================
/// APPOINTMENTS CONTROLLER
/// ============================================================
///
/// Only the patient addresses (owner decisions 2026-12-05). The server finds
/// the patient from the sign-in; the app never sends a patient ID.
///   GET  /patients/me/appointments                   own appointments
///   GET  /patients/me/booking-options                clinics and their doctors
///   GET  /patients/me/free-slots?departmentId&from&days
///   POST /patients/me/appointment-requests           ask; reception confirms
///   POST /patients/me/appointments/{id}/cancel       until 2 hours before
/// Changing a time = cancel, then ask for a new time (no direct reschedule).
class AppointmentsController extends ChangeNotifier {
  final ApiClient apiClient;
  final AuthService? authService;

  AppointmentsController({
    required this.apiClient,
    this.authService,
  });

  // ==========================================================
  // DATA
  // ==========================================================

  List<Appointment> upcoming = [];
  List<Appointment> past = [];
  List<Appointment> cancelled = [];

  List<AppointmentDepartmentOption> departments = [];
  List<AppointmentDoctorOption> doctors = [];
  List<String> availableTimes = [];

  /// Doctors of each clinic, from booking-options.
  final Map<String, List<AppointmentDoctorOption>> _doctorsByClinic = {};

  /// Shown time (HH:mm) -> the slot's exact start from the server.
  final Map<String, String> _slotStarts = {};

  AppointmentBookingData booking = AppointmentBookingData();

  // ==========================================================
  // STATE
  // ==========================================================

  bool _isLoading = false;
  bool _isRefreshing = false;
  bool _isBooking = false;
  bool _isLoadingDoctors = false;
  bool _isLoadingTimes = false;
  bool _notLinked = false;

  String? _errorMessage;
  String? _bookingError;
  String? _successMessage;
  AuthState? _authState;

  bool get isLoading => _isLoading;
  bool get isRefreshing => _isRefreshing;
  bool get isBooking => _isBooking;
  bool get isLoadingDoctors => _isLoadingDoctors;
  bool get isLoadingTimes => _isLoadingTimes;
  String? get errorMessage => _errorMessage;
  String? get bookingError => _bookingError;
  String? get successMessage => _successMessage;

  /// The app login is not linked to a hospital record yet.
  bool get notLinked => _notLinked;

  AuthState? get authState => _authState ?? authService?.state;

  bool get isAuthenticated =>
      authState?.isAuthenticated ?? (authService?.isAuthenticated ?? false);

  int get upcomingCount => upcoming.length;
  int get pastCount => past.length;
  int get cancelledCount => cancelled.length;

  // ==========================================================
  // INIT
  // ==========================================================

  Future<void> initialize() async {
    _listenToAuth();
    await load();
  }

  void _listenToAuth() {
    final service = authService;
    if (service == null) return;
    service.addListener(_onAuthStateChanged);
  }

  void _onAuthStateChanged(AuthState state) {
    final wasAuthenticated = _authState?.isAuthenticated ?? false;
    _authState = state;

    notifyListeners();

    if (state.isAuthenticated && !wasAuthenticated) {
      load();
    }

    if (!state.isAuthenticated) {
      upcoming = [];
      past = [];
      cancelled = [];
      _notLinked = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // LOAD
  // ==========================================================

  Future<void> load() async {
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _loadMine();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    if (_isRefreshing) return;

    _isRefreshing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _loadMine();
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }

  Future<void> _loadMine() async {
    if (!isAuthenticated) return;
    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/patients/me/appointments',
        dataParser: _extractList,
      );
      _notLinked = false;
      final all = (response.data ?? []).map(Appointment.fromJson).toList();
      final now = DateTime.now();
      upcoming = [];
      past = [];
      cancelled = [];
      for (final a in all) {
        if (a.status == AppointmentStatus.cancelled) {
          cancelled.add(a);
        } else if (a.status == AppointmentStatus.completed ||
            a.status == AppointmentStatus.noShow ||
            (a.scheduledAt != null && a.scheduledAt!.isBefore(now))) {
          past.add(a);
        } else {
          upcoming.add(a);
        }
      }
      // Soonest first for what is coming; newest first for the rest.
      upcoming.sort((a, b) => (a.scheduledAt ?? now).compareTo(b.scheduledAt ?? now));
    } on ApiException catch (e) {
      upcoming = [];
      past = [];
      cancelled = [];
      if (e.isNotFound) {
        _notLinked = true;
      } else {
        _errorMessage = e.message;
      }
    } catch (_) {
      _errorMessage = 'Unable to load appointments.';
    }
  }

  // ==========================================================
  // BOOKING OPTIONS
  // ==========================================================

  Future<void> loadDepartments() async {
    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/patients/me/booking-options',
        dataParser: _extractList,
      );
      final clinics = response.data ?? [];
      _doctorsByClinic.clear();
      departments = clinics.map((c) {
        final id = '${c['id'] ?? ''}';
        final list = c['doctors'];
        _doctorsByClinic[id] = list is List
            ? list
                .whereType<Map>()
                .map((d) => AppointmentDoctorOption.fromJson(Map<String, dynamic>.from(d)))
                .toList()
            : <AppointmentDoctorOption>[];
        return AppointmentDepartmentOption.fromJson({
          'id': id,
          'name': c['name'],
          'description': c['facility'],
        });
      }).where((d) => d.id.isNotEmpty).toList();
      _bookingError = null;
    } on ApiException catch (e) {
      departments = [];
      _bookingError = e.isNotFound ? null : e.message;
      if (e.isNotFound) _notLinked = true;
    } catch (_) {
      departments = [];
    }
    notifyListeners();
  }

  Future<void> loadDoctors(String departmentId) async {
    _isLoadingDoctors = true;
    notifyListeners();
    if (_doctorsByClinic.isEmpty) await loadDepartments();
    doctors = List.of(_doctorsByClinic[departmentId] ?? const []);
    _isLoadingDoctors = false;
    notifyListeners();
  }

  /// Free times of the chosen doctor on [date]: at least 2 hours from now.
  Future<void> loadAvailableTimes(String doctorId, DateTime date) async {
    _isLoadingTimes = true;
    availableTimes = [];
    _slotStarts.clear();
    notifyListeners();

    final departmentId = booking.departmentId;
    if (departmentId == null || departmentId.isEmpty) {
      _isLoadingTimes = false;
      notifyListeners();
      return;
    }

    try {
      final response = await apiClient.get<Map<String, dynamic>>(
        '/patients/me/free-slots',
        queryParameters: {
          'departmentId': departmentId,
          'from': _day(date),
          'days': '1',
        },
        dataParser: (json) => json is Map ? Map<String, dynamic>.from(json) : <String, dynamic>{},
      );
      final days = response.data?['days'];
      if (days is List) {
        for (final day in days.whereType<Map>()) {
          final slots = day['slots'];
          if (slots is! List) continue;
          for (final slot in slots.whereType<Map>()) {
            if ('${slot['providerStaffId']}' != doctorId) continue;
            final start = DateTime.tryParse('${slot['start']}');
            if (start == null) continue;
            _slotStarts[_clock(start.toLocal())] = '${slot['start']}';
          }
        }
      }
      availableTimes = _slotStarts.keys.toList()..sort();
    } catch (_) {
      availableTimes = [];
    }

    _isLoadingTimes = false;
    notifyListeners();
  }

  // ==========================================================
  // ASK FOR AN APPOINTMENT
  // ==========================================================

  Future<Appointment?> bookAppointment() async {
    if (!isAuthenticated) {
      _bookingError = 'Please sign in before asking for an appointment.';
      notifyListeners();
      return null;
    }

    if (!_validateBooking()) {
      notifyListeners();
      return null;
    }

    final start = _slotStarts[booking.time];
    if (start == null) {
      _bookingError = 'This time is no longer free. Choose another time.';
      notifyListeners();
      return null;
    }

    _isBooking = true;
    _bookingError = null;
    _successMessage = null;
    notifyListeners();

    try {
      final response = await apiClient.post<Map<String, dynamic>>(
        '/patients/me/appointment-requests',
        body: {
          'departmentId': booking.departmentId,
          'providerStaffId': booking.doctorId,
          'start': start,
          if (booking.reason.trim().isNotEmpty) 'reason': booking.reason.trim(),
        },
        dataParser: (json) => json is Map ? Map<String, dynamic>.from(json) : <String, dynamic>{},
      );

      final data = response.data ?? {};
      _successMessage = '${data['message'] ?? 'Your request was sent. Reception will confirm it.'}';
      resetBooking();
      await _loadMine();
      notifyListeners();
      final id = '${data['id'] ?? ''}';
      return upcoming.where((a) => a.id == id).firstOrNull;
    } on ApiException catch (e) {
      _bookingError = e.message;
      notifyListeners();
      return null;
    } catch (_) {
      _bookingError = 'Unable to send the request.';
      notifyListeners();
      return null;
    } finally {
      _isBooking = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // CANCEL
  // ==========================================================

  Future<bool> cancelAppointment(Appointment appointment) async {
    if (!isAuthenticated) return false;

    try {
      await apiClient.post<dynamic>(
        '/patients/me/appointments/${appointment.id}/cancel',
        body: const <String, dynamic>{},
      );
      await _loadMine();
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Not offered to patients: cancel, then ask for a new time.
  Future<bool> rescheduleAppointment({
    required Appointment appointment,
    required DateTime date,
    required String time,
  }) async {
    _errorMessage = 'To change the time, cancel this appointment and ask for a new time.';
    notifyListeners();
    return false;
  }

  // ==========================================================
  // VALIDATION
  // ==========================================================

  bool _validateBooking() {
    if (booking.departmentId == null || booking.departmentId!.isEmpty) {
      _bookingError = 'Please choose a clinic.';
      return false;
    }
    if (booking.doctorId == null || booking.doctorId!.isEmpty) {
      _bookingError = 'Please choose a doctor.';
      return false;
    }
    if (booking.date == null) {
      _bookingError = 'Please choose a day.';
      return false;
    }
    if (booking.time == null || booking.time!.isEmpty) {
      _bookingError = 'Please choose a time.';
      return false;
    }
    return true;
  }

  // ==========================================================
  // BOOKING RESET
  // ==========================================================

  void resetBooking() {
    booking = AppointmentBookingData();
    doctors = [];
    availableTimes = [];
    _slotStarts.clear();
    _bookingError = null;
  }

  void clearMessages() {
    _errorMessage = null;
    _bookingError = null;
    _successMessage = null;
    notifyListeners();
  }

  // ==========================================================
  // HELPERS
  // ==========================================================

  List<Map<String, dynamic>> _extractList(dynamic json) {
    if (json is List) {
      return json.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
    }
    if (json is Map) {
      final items = json['items'] ?? json['data'];
      if (items is List) {
        return items.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
      }
    }
    return [];
  }

  static String _two(int v) => v.toString().padLeft(2, '0');
  static String _day(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${_two(d.month)}-${_two(d.day)}';
  static String _clock(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

  @override
  void dispose() {
    authService?.removeListener(_onAuthStateChanged);
    super.dispose();
  }
}
