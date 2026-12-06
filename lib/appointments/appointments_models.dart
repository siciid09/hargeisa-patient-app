import 'package:flutter/material.dart';

/// ============================================================
/// APPOINTMENT MODELS
/// ============================================================

enum AppointmentStatus {
  confirmed,
  pending,
  completed,
  cancelled,
  rescheduled,
  noShow,
  unknown,
}

enum AppointmentType {
  consultation,
  followUp,
  procedure,
  other,
}

extension AppointmentStatusX on AppointmentStatus {
  String get apiValue {
    switch (this) {
      case AppointmentStatus.confirmed:
        return 'confirmed';
      case AppointmentStatus.pending:
        return 'pending';
      case AppointmentStatus.completed:
        return 'completed';
      case AppointmentStatus.cancelled:
        return 'cancelled';
      case AppointmentStatus.rescheduled:
        return 'rescheduled';
      case AppointmentStatus.noShow:
        return 'no_show';
      case AppointmentStatus.unknown:
        return 'unknown';
    }
  }

  String get displayValue {
    switch (this) {
      case AppointmentStatus.confirmed:
        return 'Confirmed';
      case AppointmentStatus.pending:
        return 'Pending';
      case AppointmentStatus.completed:
        return 'Completed';
      case AppointmentStatus.cancelled:
        return 'Cancelled';
      case AppointmentStatus.rescheduled:
        return 'Rescheduled';
      case AppointmentStatus.noShow:
        return 'No Show';
      case AppointmentStatus.unknown:
        return 'Unknown';
    }
  }

  static AppointmentStatus fromString(
    String? value,
  ) {
    switch ((value ?? '').trim().toLowerCase()) {
      case 'confirmed':
      case 'booked': // Maps the database 'booked' status to the UI
        return AppointmentStatus.confirmed;

      case 'pending':
      case 'requested':
        return AppointmentStatus.pending;

      case 'completed':
        return AppointmentStatus.completed;

      case 'cancelled':
      case 'canceled':
        return AppointmentStatus.cancelled;

      case 'rescheduled':
        return AppointmentStatus.rescheduled;

      case 'no_show':
      case 'noshow':
      case 'no show':
        return AppointmentStatus.noShow;

      default:
        return AppointmentStatus.unknown;
    }
  }
}

extension AppointmentTypeX on AppointmentType {
  String get apiValue {
    switch (this) {
      case AppointmentType.consultation:
        return 'consultation';
      case AppointmentType.followUp:
        return 'follow_up';
      case AppointmentType.procedure:
        return 'procedure';
      case AppointmentType.other:
        return 'other';
    }
  }

  String get displayValue {
    switch (this) {
      case AppointmentType.consultation:
        return 'Consultation';
      case AppointmentType.followUp:
        return 'Follow-up';
      case AppointmentType.procedure:
        return 'Procedure';
      case AppointmentType.other:
        return 'Other';
    }
  }

  static AppointmentType fromString(
    String? value,
  ) {
    switch ((value ?? '').trim().toLowerCase()) {
      case 'consultation':
        return AppointmentType.consultation;

      case 'follow_up':
      case 'follow-up':
      case 'followup':
        return AppointmentType.followUp;

      case 'procedure':
        return AppointmentType.procedure;

      default:
        return AppointmentType.other;
    }
  }
}

/// ============================================================
/// DOCTOR
/// ============================================================

class AppointmentDoctor {
  final String id;
  final String name;
  final String specialty;
  final String? imageUrl;
  final String? departmentId;
  final String? departmentName;

  const AppointmentDoctor({
    required this.id,
    required this.name,
    required this.specialty,
    this.imageUrl,
    this.departmentId,
    this.departmentName,
  });

  factory AppointmentDoctor.fromJson(
    Map<String, dynamic> json,
  ) {
    final department =
        _asMap(json['department']);

    return AppointmentDoctor(
      id: _string(json['id']) ?? '',
      name:
          _string(json['name']) ??
          _string(json['fullName']) ??
          _string(json['full_name']) ??
          'Doctor',
      specialty:
          _string(json['specialty']) ??
          _string(json['specialisation']) ??
          'Medical Care',
      imageUrl:
          _string(json['imageUrl']) ??
          _string(json['image_url']) ??
          _string(json['image']),
      departmentId:
          _string(json['departmentId']) ??
          _string(json['department_id']) ??
          _string(department?['id']),
      departmentName:
          _string(json['clinic']) ??
          _string(json['departmentName']) ??
          _string(json['department_name']) ??
          _string(department?['name']),
    );
  }
}

/// ============================================================
/// APPOINTMENT
/// ============================================================

class Appointment {
  final String id;

  final AppointmentDoctor? doctor;

  final String doctorName;
  final String specialty;
  final String department;
  final String? departmentId;

  final DateTime? scheduledAt;
  final String date;
  final String time;

  final String location;
  final String? room;

  final AppointmentType type;
  final AppointmentStatus status;

  final String? duration;
  final String? reason;

  final String? doctorImage;

  final String? notes;

  /// From the patient endpoint: the reference shown to reception, whether
  /// the patient may still cancel (until 2 hours before), and whether the
  /// request still waits for reception.
  final String? reference;
  final bool canCancel;
  final bool waitingForReception;
  final String? cancellationReason;

  const Appointment({
    required this.id,
    this.doctor,
    required this.doctorName,
    required this.specialty,
    required this.department,
    this.departmentId,
    this.scheduledAt,
    required this.date,
    required this.time,
    required this.location,
    this.room,
    required this.type,
    required this.status,
    this.duration,
    this.reason,
    this.doctorImage,
    this.notes,
    this.reference,
    this.canCancel = false,
    this.waitingForReception = false,
    this.cancellationReason,
  });

  factory Appointment.fromJson(
    Map<String, dynamic> json,
  ) {
    final doctorJson =
        _asMap(json['doctor']);

    final doctor = doctorJson == null
        ? null
        : AppointmentDoctor.fromJson(
            doctorJson,
          );

    final rawScheduled =
        _string(json['start']) ??
        _string(json['scheduledAt']) ??
        _string(json['scheduled_at']) ??
        _string(json['appointmentDateTime']) ??
        _string(json['appointment_datetime']);

    DateTime? scheduledAt;

    if (rawScheduled != null) {
      scheduledAt =
          DateTime.tryParse(rawScheduled)?.toLocal();
    }

    final status =
        AppointmentStatusX.fromString(
      _string(json['status']),
    );

    final type =
        AppointmentTypeX.fromString(
      _string(json['type']),
    );

    return Appointment(
      id: _string(json['id']) ?? '',
      doctor: doctor,
      doctorName:
          _string(json['doctorName']) ??
          _string(json['doctor_name']) ??
          (json['doctor'] is String ? _string(json['doctor']) : null) ??
          _string(doctor?.name) ??
          'Doctor',
      specialty:
          _string(json['specialty']) ??
          _string(json['specialisation']) ??
          _string(doctor?.specialty) ??
          'Medical Care',
      department:
          _string(json['departmentName']) ??
          _string(json['department_name']) ??
          _string(json['department']) ??
          _string(doctor?.departmentName) ??
          'General Medicine',
      departmentId:
          _string(json['departmentId']) ??
          _string(json['department_id']) ??
          _string(doctor?.departmentId),
      scheduledAt: scheduledAt,
      date:
          _string(json['date']) ??
          _formatDate(scheduledAt) ??
          '',
      time:
          _string(json['time']) ??
          _formatTime(scheduledAt) ??
          '',
      location:
          _string(json['location']) ??
          _string(json['facility']) ??
          'Hargeisa Group Hospital',
      room:
          _string(json['room']) ??
          _string(json['roomName']),
      type: type,
      status: status,
      duration:
          _string(json['duration']) ??
          _string(json['durationMinutes']),
      reason:
          _string(json['reason']) ??
          _string(json['reasonForVisit']) ??
          _string(json['reason_for_visit']),
      doctorImage:
          _string(json['doctorImage']) ??
          _string(json['doctor_image']) ??
          _string(doctor?.imageUrl),
      notes:
          _string(json['notes']),
      reference: _string(json['reference']),
      canCancel: json['canCancel'] == true,
      waitingForReception: json['waitingForReception'] == true,
      cancellationReason: _string(json['cancellationReason']),
    );
  }

  Appointment copyWith({
    AppointmentStatus? status,
    AppointmentType? type,
    String? date,
    String? time,
    DateTime? scheduledAt,
  }) {
    return Appointment(
      id: id,
      doctor: doctor,
      doctorName: doctorName,
      specialty: specialty,
      department: department,
      departmentId: departmentId,
      scheduledAt:
          scheduledAt ?? this.scheduledAt,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location,
      room: room,
      type: type ?? this.type,
      status: status ?? this.status,
      duration: duration,
      reason: reason,
      doctorImage: doctorImage,
      notes: notes,
      reference: reference,
      canCancel: canCancel,
      waitingForReception: waitingForReception,
      cancellationReason: cancellationReason,
    );
  }
}

/// ============================================================
/// APPOINTMENT COLLECTION
/// ============================================================

class AppointmentCollection {
  final List<Appointment> items;
  final int total;
  final Map<String, dynamic>? meta;

  const AppointmentCollection({
    required this.items,
    required this.total,
    this.meta,
  });
}

/// ============================================================
/// BOOKING STATE
/// ============================================================

class AppointmentBookingData {
  String? departmentId;
  String? departmentName;

  String? doctorId;
  String? doctorName;

  DateTime? date;
  String? time;

  AppointmentType type =
      AppointmentType.consultation;

  String reason = '';

  AppointmentBookingData copy() {
    return AppointmentBookingData()
      ..departmentId = departmentId
      ..departmentName = departmentName
      ..doctorId = doctorId
      ..doctorName = doctorName
      ..date = date
      ..time = time
      ..type = type
      ..reason = reason;
  }

  Map<String, dynamic> toJson() {
    String? scheduledStart;

    if (date != null && time != null) {
      try {
        final isPM = time!.toUpperCase().contains('PM');
        final timeParts = time!.split(' ')[0].split(':');
        int hour = int.parse(timeParts[0]);
        final int min = int.parse(timeParts[1]);

        if (isPM && hour < 12) hour += 12;
        if (!isPM && hour == 12) hour = 0;

        final combined = DateTime(
          date!.year,
          date!.month,
          date!.day,
          hour,
          min,
        );
        
        // Zod requires a strict UTC timestamp ending with 'Z'
        scheduledStart = combined.toUtc().toIso8601String();
      } catch (_) {}
    }

    return {
      if (departmentId != null) 'departmentId': departmentId,
      if (doctorId != null) 'providerStaffId': doctorId,
      if (scheduledStart != null) 'scheduledStart': scheduledStart,
      'appointmentType': type.apiValue,
      if (reason.trim().isNotEmpty) 'reason': reason.trim(),
    };
  }
}

/// ============================================================
/// BOOKING OPTIONS
/// ============================================================

class AppointmentDepartmentOption {
  final String id;
  final String name;
  final String? description;
  final IconData icon;
  final Color color;

  const AppointmentDepartmentOption({
    required this.id,
    required this.name,
    this.description,
    required this.icon,
    required this.color,
  });

  factory AppointmentDepartmentOption.fromJson(
    Map<String, dynamic> json,
  ) {
    return AppointmentDepartmentOption(
      id: _string(json['id']) ?? '',
      name:
          _string(json['name']) ??
          _string(json['title']) ??
          '',
      description:
          _string(json['description']),
      icon:
          _iconFromString(
            _string(json['icon']),
          ),
      color:
          Color(
        _colorValue(
              json['color'],
            ) ??
            0xFF009E49,
      ),
    );
  }
}

class AppointmentDoctorOption {
  final String id;
  final String name;
  final String specialty;
  final String? imageUrl;
  final bool available;

  const AppointmentDoctorOption({
    required this.id,
    required this.name,
    required this.specialty,
    this.imageUrl,
    this.available = true,
  });

  factory AppointmentDoctorOption.fromJson(
    Map<String, dynamic> json,
  ) {
    return AppointmentDoctorOption(
      id: _string(json['id']) ?? '',
      name:
          _string(json['name']) ??
          _string(json['fullName']) ??
          _string(json['full_name']) ??
          'Doctor',
      specialty:
          _string(json['specialty']) ??
          _string(json['title']) ??
          'Doctor',
      imageUrl:
          _string(json['imageUrl']) ??
          _string(json['image_url']) ??
          _string(json['image']),
      available:
          json['available'] == null ||
              _bool(
                json['available'],
              ),
    );
  }
}

/// ============================================================
/// HELPERS
/// ============================================================

Map<String, dynamic>? _asMap(
  dynamic value,
) {
  if (value is Map) {
    return Map<String, dynamic>.from(
      value,
    );
  }

  return null;
}

String? _string(
  dynamic value,
) {
  if (value == null) {
    return null;
  }

  final result =
      value.toString().trim();

  return result.isEmpty ? null : result;
}

bool _bool(
  dynamic value,
) {
  if (value is bool) {
    return value;
  }

  if (value is String) {
    return value.toLowerCase() == 'true';
  }

  return false;
}

int? _colorValue(
  dynamic value,
) {
  if (value is int) {
    return value;
  }

  if (value == null) {
    return null;
  }

  var valueString =
      value.toString().trim();

  valueString =
      valueString.replaceFirst('#', '');

  valueString =
      valueString.replaceFirst('0x', '');

  return int.tryParse(
    valueString,
    radix: 16,
  );
}

IconData _iconFromString(
  String? value,
) {
  switch (
      (value ?? '').toLowerCase()) {
    case 'child':
    case 'pediatrics':
      return Icons
          .child_friendly_rounded;

    case 'maternity':
      return Icons
          .pregnant_woman_rounded;

    case 'surgery':
      return Icons
          .content_cut_rounded;

    case 'radiology':
      return Icons.image_rounded;

    case 'cardiology':
      return Icons.favorite_rounded;

    case 'dental':
      return Icons
          .medical_services_rounded;

    default:
      return Icons
          .medical_services_rounded;
  }
}

String? _formatDate(
  DateTime? value,
) {
  if (value == null) {
    return null;
  }

  const weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${weekdays[value.weekday - 1]}, '
      '${value.day} ${months[value.month - 1]} '
      '${value.year}';
}

String? _formatTime(
  DateTime? value,
) {
  if (value == null) {
    return null;
  }

  final hour =
      value.hour == 0
          ? 12
          : value.hour > 12
              ? value.hour - 12
              : value.hour;

  final minute =
      value.minute.toString().padLeft(
            2,
            '0',
          );

  final period =
      value.hour >= 12
          ? 'PM'
          : 'AM';

  return '$hour:$minute $period';
}