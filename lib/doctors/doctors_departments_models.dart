/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// DOCTORS & DEPARTMENTS — DOMAIN MODELS
/// ============================================================
/// Real API/domain models for:
///   GET /staff
///   GET /departments
///
/// No mock data, ratings, availability, or generated clinical data.
/// ============================================================

class HospitalDoctor {
  final String id;
  final String? employeeNumber;
  final String firstName;
  final String? middleName;
  final String? lastName;
  final String? displayNameFromApi;
  final String? professionalTitle;
  final String? licenseNumber;
  final String? licenseExpiryDate;
  final String? phone;
  final String? email;
  final String employmentStatus;
  final Set<String> departmentIds;
  final Map<String, dynamic> metadata;

  const HospitalDoctor({
    required this.id,
    this.employeeNumber,
    required this.firstName,
    this.middleName,
    this.lastName,
    this.displayNameFromApi,
    this.professionalTitle,
    this.licenseNumber,
    this.licenseExpiryDate,
    this.phone,
    this.email,
    required this.employmentStatus,
    this.departmentIds = const <String>{},
    this.metadata = const <String, dynamic>{},
  });

  factory HospitalDoctor.fromJson(Map<String, dynamic> json) {
    return HospitalDoctor(
      id: _string(json['id']),
      employeeNumber: _nullableString(
        json['employeeNumber'] ?? json['employee_number'],
      ),
      firstName: _string(
        json['firstName'] ?? json['first_name'],
        fallback: 'Staff',
      ),
      middleName: _nullableString(
        json['middleName'] ?? json['middle_name'],
      ),
      lastName: _nullableString(
        json['lastName'] ?? json['last_name'],
      ),
      displayNameFromApi: _nullableString(
        json['displayName'] ?? json['display_name'],
      ),
      professionalTitle: _nullableString(
        json['professionalTitle'] ?? json['professional_title'],
      ),
      licenseNumber: _nullableString(
        json['licenseNumber'] ?? json['license_number'],
      ),
      licenseExpiryDate: _nullableString(
        json['licenseExpiryDate'] ?? json['license_expiry_date'],
      ),
      phone: _nullableString(json['phone']),
      email: _nullableString(json['email']),
      employmentStatus: _string(
        json['employmentStatus'] ?? json['employment_status'],
        fallback: 'unknown',
      ),
      departmentIds: _extractDepartmentIds(json),
      metadata: _map(json['metadata']),
    );
  }

  String get displayName {
    final apiName = displayNameFromApi?.trim();
    if (apiName != null && apiName.isNotEmpty) return apiName;

    final parts = <String>[];
    for (final value in <String?>[firstName, middleName, lastName]) {
      final text = value?.trim() ?? '';
      if (text.isNotEmpty) parts.add(text);
    }

    return parts.isEmpty ? 'Doctor' : parts.join(' ');
  }

  String get title {
    final value = professionalTitle?.trim();
    return value == null || value.isEmpty ? 'Doctor' : value;
  }

  bool get isActive => employmentStatus.toLowerCase() == 'active';

  /// The current staff API does not expose a dedicated doctor boolean.
  /// Doctors are therefore identified from the professional title.
  bool get isDoctor {
    final value = (professionalTitle ?? '').trim().toLowerCase();
    if (value.isEmpty) return false;

    const terms = <String>[
      'doctor',
      'physician',
      'medical officer',
      'medical doctor',
      'surgeon',
      'dentist',
      'dr.',
      'dr ',
    ];

    return terms.any(value.contains);
  }

  bool matches(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;

    return <String>[
      displayName,
      title,
      employeeNumber ?? '',
      licenseNumber ?? '',
      email ?? '',
      phone ?? '',
    ].any((value) => value.toLowerCase().contains(normalized));
  }
}

class HospitalDepartment {
  final String id;
  final String facilityId;
  final String? parentDepartmentId;
  final String code;
  final String name;
  final String? departmentType;
  final String? description;
  final bool active;
  final Map<String, dynamic> metadata;

  const HospitalDepartment({
    required this.id,
    required this.facilityId,
    this.parentDepartmentId,
    required this.code,
    required this.name,
    this.departmentType,
    this.description,
    required this.active,
    this.metadata = const <String, dynamic>{},
  });

  factory HospitalDepartment.fromJson(Map<String, dynamic> json) {
    return HospitalDepartment(
      id: _string(json['id']),
      facilityId: _string(
        json['facilityId'] ?? json['facility_id'],
      ),
      parentDepartmentId: _nullableString(
        json['parentDepartmentId'] ?? json['parent_department_id'],
      ),
      code: _string(json['code']),
      name: _string(json['name'], fallback: 'Department'),
      departmentType: _nullableString(
        json['departmentType'] ?? json['department_type'],
      ),
      description: _nullableString(json['description']),
      active: _bool(json['active'], fallback: true),
      metadata: _map(json['metadata']),
    );
  }

  bool matches(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;

    return <String>[
      name,
      code,
      departmentType ?? '',
      description ?? '',
    ].any((value) => value.toLowerCase().contains(normalized));
  }
}

String _string(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
}

String? _nullableString(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

bool _bool(dynamic value, {bool fallback = false}) {
  if (value is bool) return value;
  if (value is num) return value != 0;

  if (value is String) {
    switch (value.trim().toLowerCase()) {
      case 'true':
      case '1':
      case 'yes':
        return true;
      case 'false':
      case '0':
      case 'no':
        return false;
    }
  }

  return fallback;
}

Map<String, dynamic> _map(dynamic value) {
  if (value is Map<String, dynamic>) {
    return Map<String, dynamic>.unmodifiable(value);
  }
  if (value is Map) {
    return Map<String, dynamic>.unmodifiable(
      Map<String, dynamic>.from(value),
    );
  }
  return const <String, dynamic>{};
}

Set<String> _extractDepartmentIds(Map<String, dynamic> json) {
  final result = <String>{};

  final candidates = <dynamic>[
    json['departmentIds'],
    json['department_ids'],
  ];

  for (final candidate in candidates) {
    if (candidate is List) {
      for (final item in candidate) {
        final value = _nullableString(item);
        if (value != null) result.add(value);
      }
    }
  }

  final assignments =
      json['departmentAssignments'] ?? json['department_assignments'];

  if (assignments is List) {
    for (final assignment in assignments) {
      if (assignment is Map) {
        final value = _nullableString(
          assignment['departmentId'] ?? assignment['department_id'],
        );
        if (value != null) result.add(value);
      }
    }
  }

  return Set<String>.unmodifiable(result);
}
