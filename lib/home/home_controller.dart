import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/auth/auth_state.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';


/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// HOME CONTROLLER (REAL DATA VERSION)
/// ============================================================
///
/// Responsibilities:
///
/// - Load departments from hms.departments through /departments
/// - Load the authenticated patient's upcoming appointment through /appointments
/// - Provide UI-only quick actions
/// - Use an online image only as the permitted hero-image fallback
/// - Track authentication state
/// - Provide loading / error state
///

class HomeController extends ChangeNotifier {
  final ApiClient apiClient;
  final AuthService? authService;

  HomeController({
    required this.apiClient,
    this.authService,
  });

  // ==========================================================
  // STATE
  // ==========================================================

  bool _isLoading = false;
  bool _isRefreshing = false;

  String? _errorMessage;

  AuthState? _authState;

  // ==========================================================
  // HOME DATA
  // ==========================================================

  String? hospitalName;
  String? tagline;

  String? heroTitle;
  String? heroSubtitle;
  String? heroImage;

  String? emergencyTitle;
  String? emergencySubtitle;
  String? emergencyPhone;

  List<HomeQuickAction> quickActions = [];
  List<HomeDepartment> departments = [];
  List<HomeNews> news = [];
  HomeAppointment? upcomingAppointment;

  // ==========================================================
  // GETTERS
  // ==========================================================

  bool get isLoading => _isLoading;

  bool get isRefreshing => _isRefreshing;

  String? get errorMessage => _errorMessage;

  bool get hasError => _errorMessage != null;

  bool get isAuthenticated =>
      _authState?.isAuthenticated ??
      (authService?.isAuthenticated ?? false);

  AuthState? get authState => _authState ?? authService?.state;

  String? get patientName => authState?.displayName;

  String? get patientNumber => authState?.patientNumber;

  bool get hasUpcomingAppointment => upcomingAppointment != null;

  // ==========================================================
  // INITIALIZATION
  // ==========================================================

  Future<void> initialize() async {
    if (_isLoading) {
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _listenToAuth();

    try {
      _loadUiDefaults();

      await _loadPublicHomeData();

      if (isAuthenticated) {
        await _loadPatientHomeData();
      }
    } catch (e) {
      _errorMessage = 'Unable to refresh some hospital information.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // AUTH LISTENER
  // ==========================================================

  void _listenToAuth() {
    final service = authService;
    if (service == null) return;
    service.addListener(_handleAuthStateChanged);
  }

  void _handleAuthStateChanged(AuthState state) {
    _authState = state;
    notifyListeners();

    if (state.isAuthenticated) {
      // Force fetch the latest user data to fix the "Patient" name bug
      authService?.fetchCurrentUser().then((_) {
        _loadPatientHomeData();
      }).catchError((_) {
        // Continue loading home data even if the /auth/me refresh fails
        _loadPatientHomeData(); 
      });
    } else {
      upcomingAppointment = null;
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
      await _loadPublicHomeData();

      if (isAuthenticated) {
        await _loadPatientHomeData();
      }
    } catch (_) {
      _errorMessage = 'Unable to refresh the home page.';
    } finally {
      _isRefreshing = false;
      notifyListeners();
    }
  }

  // ==========================================================
  // PUBLIC DATA
  // ==========================================================

  /// Clinics that take appointment requests. Only the patient address is
  /// used (staff addresses refuse patients), so the list needs a sign-in.
  Future<void> _loadPublicHomeData() async {
    if (!isAuthenticated) {
      departments = [];
      notifyListeners();
      return;
    }
    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/patients/me/booking-options',
        dataParser: (json) => _extractList(json),
      );

      final data = response.data ?? [];
      departments = data
          .take(8)
          .map((c) => HomeDepartment.fromJson({
                'id': c['id'],
                'name': c['name'],
                'description': c['facility'],
              }))
          .where((department) => department.id.isNotEmpty && department.title.isNotEmpty)
          .toList();
    } catch (_) {
      departments = [];
    }

    // News and quick actions do not have backend endpoints.
    // Quick actions are local UI actions.
    notifyListeners();
  }

  // ==========================================================
  // PATIENT DATA (UPCOMING APPOINTMENT)
  // ==========================================================

  /// The next appointment, from the patient's own list (the server finds the
  /// patient from the sign-in; no patient ID is sent).
  Future<void> _loadPatientHomeData() async {
    if (!isAuthenticated) {
      upcomingAppointment = null;
      notifyListeners();
      return;
    }

    try {
      final response = await apiClient.get<List<Map<String, dynamic>>>(
        '/patients/me/appointments',
        dataParser: (json) {
          return _extractList(json);
        },
      );

      final now = DateTime.now();
      final next = (response.data ?? [])
          .where((a) => a['status'] != 'cancelled' && a['status'] != 'completed')
          .where((a) => (DateTime.tryParse('${a['start']}') ?? now).isAfter(now))
          .toList()
        ..sort((a, b) => '${a['start']}'.compareTo('${b['start']}'));

      if (next.isNotEmpty) {
        final a = next.first;
        upcomingAppointment = HomeAppointment.fromJson({
          'id': a['id'],
          'doctorName': a['doctor'],
          'specialty': a['clinic'],
          'scheduledAt': DateTime.tryParse('${a['start']}')?.toLocal().toIso8601String(),
          'location': a['facility'],
          'status': a['waitingForReception'] == true ? 'Waiting for reception' : 'Confirmed',
        });
      } else {
        upcomingAppointment = null;
      }
    } catch (e) {
      debugPrint('Home appointment: $e');
      upcomingAppointment = null;
    }

    notifyListeners();
  }
  List<Map<String, dynamic>> _extractList(dynamic json) {
    if (json is List) {
      return json
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

    if (json is Map) {
      final items =
          json['items'] ??
          json['data'] ??
          json['appointments'] ??
          json['doctors'] ??
          json['departments'];

      if (items is List) {
        return items
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }
    }

    return <Map<String, dynamic>>[];
  }



  // ==========================================================
  // UI-ONLY DEFAULTS
  // ==========================================================

  void _loadUiDefaults() {
    heroImage = ''; // no outside photos: the hero shows the green background
    hospitalName = 'Hargeisa Group Hospital';
    tagline = 'Caring for a Healthier Somaliland';
    heroTitle = 'Quality Healthcare\nFor A Brighter\nTomorrow';
    heroSubtitle = 'Expert Care  •  Modern Facilities  •  A Healthier Somaliland';
    emergencyTitle = '24/7 Emergency Services';
    emergencySubtitle = 'We are always here when you need us.';
    emergencyPhone = '999';

    quickActions = const [
      HomeQuickAction(id: 'book', title: 'Book\nAppointment', iconName: 'calendar', type: 'appointment'),
      HomeQuickAction(id: 'doctors', title: 'Find\nDoctor', iconName: 'doctor', type: 'doctors'),
      HomeQuickAction(id: 'departments', title: 'Departments', iconName: 'hospital', type: 'departments'),
      HomeQuickAction(id: 'emergency', title: 'Emergency', iconName: 'emergency', type: 'emergency'),
    ];

    // Restoring the beautiful Department cards!
    departments = const [
      HomeDepartment(id: 'general-medicine', title: 'General\nMedicine', iconName: 'medical', colorValue: 0xFF009E49),
      HomeDepartment(id: 'pediatrics', title: 'Pediatrics', iconName: 'child', colorValue: 0xFF009E49),
      HomeDepartment(id: 'maternity', title: 'Maternity', iconName: 'maternity', colorValue: 0xFF7656D9),
      HomeDepartment(id: 'surgery', title: 'Surgery', iconName: 'surgery', colorValue: 0xFF147D9A),
    ];
    
    news = [];
    upcomingAppointment = null;
  }

  // ==========================================================
  // HELPERS
  // ==========================================================

  String? _string(dynamic value) {
    if (value == null) return null;
    final stringValue = value.toString().trim();
    return stringValue.isEmpty ? null : stringValue;
  }

  @override
  void dispose() {
    authService?.removeListener(_handleAuthStateChanged);
    super.dispose();
  }
}

// ============================================================
// QUICK ACTION MODEL
// ============================================================

class HomeQuickAction {
  final String? id;
  final String title;
  final String iconName;
  final String type;

  const HomeQuickAction({
    this.id,
    required this.title,
    required this.iconName,
    required this.type,
  });

  factory HomeQuickAction.fromJson(Map<String, dynamic> json) {
    return HomeQuickAction(
      id: _readString(json['id']),
      title: _readString(json['title']) ?? '',
      iconName: _readString(json['icon']) ?? _readString(json['iconName']) ?? 'default',
      type: _readString(json['type']) ?? 'custom',
    );
  }
}

// ============================================================
// DEPARTMENT MODEL
// ============================================================

class HomeDepartment {
  final String id;
  final String title;
  final String? description;
  final String iconName;
  final int colorValue;
  final String? imageUrl;

  const HomeDepartment({
    required this.id,
    required this.title,
    this.description,
    required this.iconName,
    required this.colorValue,
    this.imageUrl,
  });

  Color get color => Color(colorValue);

  factory HomeDepartment.fromJson(Map<String, dynamic> json) {
    return HomeDepartment(
      id: _readString(json['id']) ?? '',
      title: _readString(json['name']) ?? _readString(json['title']) ?? '',
      description: _readString(json['description']),
      iconName: _readString(json['icon']) ?? 'medical',
      colorValue: _readColorValue(json['color']) ?? 0xFF009E49,
      imageUrl: _readString(json['imageUrl']) ?? _readString(json['image_url']),
    );
  }
}

// ============================================================
// NEWS MODEL
// ============================================================

class HomeNews {
  final String id;
  final String? image;
  final String category;
  final String title;
  final String description;
  final String date;

  const HomeNews({
    required this.id,
    this.image,
    required this.category,
    required this.title,
    required this.description,
    required this.date,
  });

  factory HomeNews.fromJson(Map<String, dynamic> json) {
    return HomeNews(
      id: _readString(json['id']) ?? '',
      image: _readString(json['image']) ?? _readString(json['imageUrl']) ?? _readString(json['image_url']),
      category: _readString(json['category']) ?? 'Health',
      title: _readString(json['title']) ?? '',
      description: _readString(json['description']) ?? '',
      date: _readString(json['date']) ?? _readString(json['publishedAt']) ?? '',
    );
  }
}

// ============================================================
// APPOINTMENT MODEL
// ============================================================

class HomeAppointment {
  final String id;
  final String doctorName;
  final String specialty;
  final String date;
  final String time;
  final String location;
  final String? room;
  final String status;
  final String type;
  final String? doctorImage;

  const HomeAppointment({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.date,
    required this.time,
    required this.location,
    this.room,
    required this.status,
    required this.type,
    this.doctorImage,
  });

  /// Uses the same appointment response fields as Appointment.fromJson
  /// in the working Appointments screen.
  factory HomeAppointment.fromJson(Map<String, dynamic> json) {
    final doctor = _asMap(json['doctor']);

    final rawScheduled =
        _readString(json['scheduledAt']) ??
        _readString(json['scheduled_at']) ??
        _readString(json['appointmentDateTime']) ??
        _readString(json['appointment_datetime']);

    final scheduledAt =
        rawScheduled == null ? null : DateTime.tryParse(rawScheduled);

    return HomeAppointment(
      id: _readString(json['id']) ?? '',
      doctorName:
          _readString(json['doctorName']) ??
          _readString(json['doctor_name']) ??
          _readString(doctor?['name']) ??
          _readString(doctor?['fullName']) ??
          _readString(doctor?['full_name']) ??
          'Doctor',
      specialty:
          _readString(json['specialty']) ??
          _readString(json['specialisation']) ??
          _readString(doctor?['specialty']) ??
          'Medical Care',
      date:
          _readString(json['date']) ??
          _formatDate(scheduledAt) ??
          '',
      time:
          _readString(json['time']) ??
          _formatTime(scheduledAt) ??
          '',
      location: _readString(json['location']) ?? '',
      room:
          _readString(json['room']) ??
          _readString(json['roomName']),
      status: _readString(json['status']) ?? '',
      type: _readString(json['type']) ?? 'Consultation',
      doctorImage:
          _readString(json['doctorImage']) ??
          _readString(json['doctor_image']) ??
          _readString(doctor?['imageUrl']) ??
          _readString(doctor?['image_url']) ??
          _readString(doctor?['image']),
    );
  }
}

// ============================================================
// PARSING HELPERS
// ============================================================

String? _readString(dynamic value) {
  if (value == null) return null;
  final result = value.toString().trim();
  return result.isEmpty ? null : result;
}

Map<String, dynamic>? _asMap(dynamic value) {
  if (value is Map) return Map<String, dynamic>.from(value);
  return null;
}

String? _formatDate(DateTime? value) {
  if (value == null) return null;

  return '${value.day.toString().padLeft(2, '0')}/'
      '${value.month.toString().padLeft(2, '0')}/'
      '${value.year.toString().padLeft(4, '0')}';
}

String? _formatTime(DateTime? value) {
  if (value == null) return null;

  final hour24 = value.hour;
  final minute = value.minute.toString().padLeft(2, '0');
  final suffix = hour24 >= 12 ? 'PM' : 'AM';
  final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;

  return '$hour12:$minute $suffix';
}

int? _readColorValue(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  
  final text = value.toString().trim();
  if (text.isEmpty) return null;

  final normalized = text.replaceFirst('#', '').replaceFirst('0x', '');
  return int.tryParse(normalized, radix: 16);
}