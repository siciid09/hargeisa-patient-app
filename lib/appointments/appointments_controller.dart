import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'appointments_models.dart';
/// ============================================================
/// APPOINTMENTS CONTROLLER (NO FALLBACK DATA)
/// ============================================================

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

  AppointmentBookingData booking = AppointmentBookingData();

  // ==========================================================
  // STATE
  // ==========================================================

  bool _isLoading = false;
  bool _isRefreshing = false;
  bool _isBooking = false;
  bool _isLoadingDoctors = false;
  bool _isLoadingTimes = false;

  String? _errorMessage;
  String? _bookingError;
  String? _successMessage;
  AuthState? _authState;

  // ==========================================================
  // GETTERS
  // ==========================================================

  bool get isLoading => _isLoading;
  bool get isRefreshing => _isRefreshing;
  bool get isBooking => _isBooking;
  bool get isLoadingDoctors => _isLoadingDoctors;
  bool get isLoadingTimes => _isLoadingTimes;
  String? get errorMessage => _errorMessage;
  String? get bookingError => _bookingError;
  String? get successMessage => _successMessage;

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
      notifyListeners();
    }
  }

  // ==========================================================
  // LOAD EVERYTHING
  // ==========================================================

  Future<void> load() async {
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.wait([
        _loadUpcoming(),
        _loadPast(),
        _loadCancelled(),
      ]);
    } catch (e) {
      _errorMessage = 'Unable to load appointments.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // REFRESH
  // ==========================================================

  Future<void> refresh() async {
    if (_isRefreshing) return;

    _isRefreshing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.wait([
        _loadUpcoming(),
        _loadPast(),
        _loadCancelled(),
      ]);
    } catch (_) {
      _errorMessage = 'Unable to refresh appointments.';
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // UPCOMING
  // ==========================================================

  Future<void> _loadUpcoming() async {
    if (!isAuthenticated || authState?.patientId == null) return;

    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/appointments',
        queryParameters: {
          'patientId': authState!.patientId!,
          'status': 'booked', // DB uses 'booked', not 'upcoming'
        },
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      if (data.isNotEmpty) {
        upcoming = data.map(Appointment.fromJson).toList();
      } else {
        upcoming = [];
      }
    } on ApiException {
      upcoming = [];
    }
  }

  // ==========================================================
  // PAST
  // ==========================================================

  Future<void> _loadPast() async {
    if (!isAuthenticated || authState?.patientId == null) return;

    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/appointments',
        queryParameters: {
          'patientId': authState!.patientId!,
          'status': 'completed', // DB uses 'completed', not 'past'
        },
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      if (data.isNotEmpty) {
        past = data.map(Appointment.fromJson).toList();
      } else {
        past = [];
      }
    } on ApiException {
      past = [];
    }
  }

  // ==========================================================
  // CANCELLED
  // ==========================================================

  Future<void> _loadCancelled() async {
    if (!isAuthenticated || authState?.patientId == null) return;

    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/appointments',
        queryParameters: {
          'patientId': authState!.patientId!,
          'status': 'cancelled',
        },
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      if (data.isNotEmpty) {
        cancelled = data.map(Appointment.fromJson).toList();
      } else {
        cancelled = [];
      }
    } on ApiException {
      cancelled = [];
    }
  }

  // ==========================================================
  // BOOKING DATA
  // ==========================================================

  Future<void> loadDepartments() async {
    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/departments',
        queryParameters: {'forAppointments': 'true'},
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      if (data.isNotEmpty) {
        departments = data.map(AppointmentDepartmentOption.fromJson).toList();
      } else {
        departments = [];
      }
    } catch (_) {
      departments = [];
    }
    notifyListeners();
  }

  Future<void> loadDoctors(String departmentId) async {
    _isLoadingDoctors = true;
    doctors = [];
    booking.doctorId = null;
    booking.doctorName = null;
    notifyListeners();

    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/staff',
        queryParameters: {
          'departmentId': departmentId,
          'available': 'true',
          'role': 'doctor',
        },
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      if (data.isNotEmpty) {
        doctors = data.map(AppointmentDoctorOption.fromJson).toList();
      }
    } catch (_) {
      doctors = [];
    }

    _isLoadingDoctors = false;
    notifyListeners();
  }

  Future<void> loadAvailableTimes(String doctorId, DateTime date) async {
    _isLoadingTimes = true;
    availableTimes = [];
    notifyListeners();

    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/appointments/availability',
        queryParameters: {
          'doctorId': doctorId,
          'date':
              '${date.year.toString().padLeft(4, '0')}-'
              '${date.month.toString().padLeft(2, '0')}-'
              '${date.day.toString().padLeft(2, '0')}',
        },
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      availableTimes = data
          .map((item) => item['time']?.toString() ?? '')
          .where((value) => value.isNotEmpty)
          .toList();
    } catch (_) {
      availableTimes = [];
    }

    _isLoadingTimes = false;
    notifyListeners();
  }// ==========================================================
  // BOOK APPOINTMENT
  // ==========================================================

  Future<Appointment?> bookAppointment() async {
    if (!isAuthenticated) {
      _bookingError = 'Please sign in before booking an appointment.';
      notifyListeners();
      return null;
    }

    if (!_validateBooking()) {
      notifyListeners();
      return null;
    }

    _isBooking = true;
    _bookingError = null;
    _successMessage = null;
    notifyListeners();

    try {
      final payload = booking.toJson();
      
      // Ensure the patient ID actually exists in the auth state before sending
      if (authState?.patientId == null || authState!.patientId!.isEmpty) {
        _bookingError = 'Patient record is not linked. Please sign out and sign back in.';
        _isBooking = false;
        notifyListeners();
        return null;
      }

      // Use the exact logged-in patient's ID dynamically
      payload['patientId'] = authState!.patientId;
      
      // Never replace the selected department/provider or the account's
      // facility with unrelated IDs. The backend validates all three against
      // the authenticated organization and the provider's available schedule.
      final facilityId = authState?.facilityId;
      if (facilityId == null || facilityId.isEmpty) {
        _bookingError =
            'A facility must be assigned to your account before booking.';
        notifyListeners();
        return null;
      }
      payload['facilityId'] = facilityId;

      final response = await apiClient.post<Map<String, dynamic>>(
        '/appointments',
        body: payload,
        dataParser: (json) {
          if (json is Map) return Map<String, dynamic>.from(json);
          return <String, dynamic>{};
        },
      );

      final data = response.data ?? {};
      final appointment = _extractAppointment(data);

      if (appointment != null) {
        upcoming.insert(0, appointment);
        _successMessage = 'Appointment booked successfully.';
        resetBooking();
        notifyListeners();
        return appointment;
      }

      _successMessage = 'Appointment requested successfully.';
      notifyListeners();
      await refresh();
      return null;
    } on ApiException catch (e) {
      _bookingError = e.message;
      notifyListeners();
      return null;
    } catch (_) {
      _bookingError = 'Unable to book the appointment.';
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
      await apiClient.patch<dynamic>(
        '/appointments/${appointment.id}',
        body: {'status': 'cancelled'},
      );

      final index = upcoming.indexWhere((item) => item.id == appointment.id);

      if (index >= 0) {
        final cancelledAppointment = upcoming.removeAt(index).copyWith(
          status: AppointmentStatus.cancelled,
        );
        cancelled.insert(0, cancelledAppointment);
      }

      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  // ==========================================================
  // RESCHEDULE
  // ==========================================================

  Future<bool> rescheduleAppointment({
    required Appointment appointment,
    required DateTime date,
    required String time,
  }) async {
    if (!isAuthenticated) return false;

    try {
      await apiClient.patch<dynamic>(
        '/appointments/${appointment.id}',
        body: {
          'date':
              '${date.year.toString().padLeft(4, '0')}-'
              '${date.month.toString().padLeft(2, '0')}-'
              '${date.day.toString().padLeft(2, '0')}',
          'time': time,
          'status': 'rescheduled',
        },
      );

      final index = upcoming.indexWhere((item) => item.id == appointment.id);

      if (index >= 0) {
        upcoming[index] = appointment.copyWith(
          status: AppointmentStatus.rescheduled,
          date: '${_weekday(date)}, ${date.day} ${_month(date)} ${date.year}',
          time: time,
          scheduledAt: date,
        );
      }

      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  // ==========================================================
  // VALIDATION
  // ==========================================================

  bool _validateBooking() {
    if (booking.departmentId == null || booking.departmentId!.isEmpty) {
      _bookingError = 'Please select a department.';
      return false;
    }
    if (booking.doctorId == null || booking.doctorId!.isEmpty) {
      _bookingError = 'Please select a doctor.';
      return false;
    }
    if (booking.date == null) {
      _bookingError = 'Please select a date.';
      return false;
    }
    if (booking.time == null || booking.time!.isEmpty) {
      _bookingError = 'Please select a time.';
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
    _bookingError = null;
  }

  void clearMessages() {
    _errorMessage = null;
    _bookingError = null;
    _successMessage = null;
    notifyListeners();
  }

  // ==========================================================
  // RESPONSE HELPERS
  // ==========================================================

  List<Map<String, dynamic>> _extractList(dynamic json) {
    if (json is List) {
      return json.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
    }
    if (json is Map) {
      final items = json['items'] ??
          json['data'] ??
          json['appointments'] ??
          json['doctors'] ??
          json['departments'];

      if (items is List) {
        return items.whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList();
      }
    }
    return [];
  }

  Appointment? _extractAppointment(Map<String, dynamic> data) {
    if (data['appointment'] is Map) {
      return Appointment.fromJson(Map<String, dynamic>.from(data['appointment'] as Map));
    }
    if (data['data'] is Map) {
      return Appointment.fromJson(Map<String, dynamic>.from(data['data'] as Map));
    }
    return null;
  }

  String _weekday(DateTime date) {
    const values = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return values[date.weekday - 1];
  }

  String _month(DateTime date) {
    const values = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return values[date.month - 1];
  }

  @override
  void dispose() {
    authService?.removeListener(_onAuthStateChanged);
    super.dispose();
  }
}
