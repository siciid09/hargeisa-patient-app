class ProfileAccount {
  final String id;
  final String authUserId;
  final String? username;
  final String? email;
  final String? phone;
  final String status;
  final String? locale;
  final String? displayName;
  final String? address;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProfileAccount({
    required this.id,
    required this.authUserId,
    required this.username,
    required this.email,
    required this.phone,
    required this.status,
    required this.locale,
    required this.displayName,
    required this.address,
    required this.emergencyContactName,
    required this.emergencyContactPhone,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProfileAccount.fromJson(Map<String, dynamic> json) {
    return ProfileAccount(
      id: _string(json['id']) ?? '',
      authUserId: _string(json['authUserId']) ?? _string(json['auth_user_id']) ?? '',
      username: _string(json['username']),
      email: _string(json['email']),
      phone: _string(json['phone']),
      status: _string(json['status']) ?? 'active',
      locale: _string(json['locale']),
      displayName: _string(json['displayName']) ?? _string(json['display_name']),
      address: _string(json['address']),
      emergencyContactName:
          _string(json['emergencyContactName']) ?? _string(json['emergency_contact_name']),
      emergencyContactPhone:
          _string(json['emergencyContactPhone']) ?? _string(json['emergency_contact_phone']),
      createdAt: _date(json['createdAt'] ?? json['created_at']),
      updatedAt: _date(json['updatedAt'] ?? json['updated_at']),
    );
  }
}

class ProfilePatient {
  final String id;
  final String organizationId;
  final String medicalRecordNumber;
  final String firstName;
  final String? middleName;
  final String? lastName;
  final String? preferredName;
  final String? sexAtBirth;
  final String? genderIdentity;
  final String? dateOfBirth;
  final bool dateOfBirthEstimated;
  final String? maritalStatus;
  final String? nationality;
  final String? occupation;
  final String? preferredLanguage;
  final String? bloodGroup;
  final String? rhesusFactor;
  final String? photoStoragePath;
  final String status;
  final String? address;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProfilePatient({
    required this.id,
    required this.organizationId,
    required this.medicalRecordNumber,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.preferredName,
    required this.sexAtBirth,
    required this.genderIdentity,
    required this.dateOfBirth,
    required this.dateOfBirthEstimated,
    required this.maritalStatus,
    required this.nationality,
    required this.occupation,
    required this.preferredLanguage,
    required this.bloodGroup,
    required this.rhesusFactor,
    required this.photoStoragePath,
    required this.status,
    required this.address,
    required this.emergencyContactName,
    required this.emergencyContactPhone,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProfilePatient.fromJson(Map<String, dynamic> json) {
    return ProfilePatient(
      id: _string(json['id']) ?? '',
      organizationId:
          _string(json['organizationId']) ?? _string(json['organization_id']) ?? '',
      medicalRecordNumber:
          _string(json['medicalRecordNumber']) ?? _string(json['medical_record_number']) ?? '',
      firstName: _string(json['firstName']) ?? _string(json['first_name']) ?? '',
      middleName: _string(json['middleName']) ?? _string(json['middle_name']),
      lastName: _string(json['lastName']) ?? _string(json['last_name']),
      preferredName: _string(json['preferredName']) ?? _string(json['preferred_name']),
      sexAtBirth: _string(json['sexAtBirth']) ?? _string(json['sex_at_birth']),
      genderIdentity: _string(json['genderIdentity']) ?? _string(json['gender_identity']),
      dateOfBirth: _string(json['dateOfBirth']) ?? _string(json['date_of_birth']),
      dateOfBirthEstimated:
          json['dateOfBirthEstimated'] as bool? ?? json['date_of_birth_estimated'] as bool? ?? false,
      maritalStatus: _string(json['maritalStatus']) ?? _string(json['marital_status']),
      nationality: _string(json['nationality']),
      occupation: _string(json['occupation']),
      preferredLanguage:
          _string(json['preferredLanguage']) ?? _string(json['preferred_language']),
      bloodGroup: _string(json['bloodGroup']) ?? _string(json['blood_group']),
      rhesusFactor: _string(json['rhesusFactor']) ?? _string(json['rhesus_factor']),
      photoStoragePath:
          _string(json['photoStoragePath']) ?? _string(json['photo_storage_path']),
      status: _string(json['status']) ?? 'active',
      address: _string(json['address']),
      emergencyContactName:
          _string(json['emergencyContactName']) ?? _string(json['emergency_contact_name']),
      emergencyContactPhone:
          _string(json['emergencyContactPhone']) ?? _string(json['emergency_contact_phone']),
      createdAt: _date(json['createdAt'] ?? json['created_at']),
      updatedAt: _date(json['updatedAt'] ?? json['updated_at']),
    );
  }

  String get fullName {
    final values = [firstName, middleName, lastName]
        .where((value) => value != null && value!.trim().isNotEmpty)
        .map((value) => value!.trim());
    return values.join(' ');
  }

  String get preferredOrFullName {
    return preferredName?.trim().isNotEmpty == true
        ? preferredName!.trim()
        : fullName;
  }
}

class ProfileStats {
  final int appointmentsCount;
  final int visitsCount;

  const ProfileStats({
    required this.appointmentsCount,
    required this.visitsCount,
  });

  factory ProfileStats.fromJson(Map<String, dynamic> json) {
    return ProfileStats(
      appointmentsCount:
          _int(json['appointmentsCount'] ?? json['appointments_count']),
      visitsCount: _int(json['visitsCount'] ?? json['visits_count']),
    );
  }
}

class ProfileData {
  final ProfileAccount account;
  final ProfilePatient? patient;
  final ProfileStats stats;

  const ProfileData({
    required this.account,
    required this.patient,
    required this.stats,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    final accountJson = _map(json['account']);
    final patientJson = _map(json['patient']);
    final statsJson = _map(json['stats']);

    if (accountJson == null) {
      throw const FormatException('Profile account data is missing.');
    }

    return ProfileData(
      account: ProfileAccount.fromJson(accountJson),
      patient: patientJson == null ? null : ProfilePatient.fromJson(patientJson),
      stats: ProfileStats.fromJson(statsJson ?? const {}),
    );
  }

  String get displayName {
    final patientName = patient?.preferredOrFullName.trim();
    if (patientName != null && patientName.isNotEmpty) {
      return patientName;
    }

    final accountName = account.displayName?.trim();
    if (accountName != null && accountName.isNotEmpty) {
      return accountName;
    }

    return account.email?.trim().isNotEmpty == true
        ? account.email!.trim()
        : account.phone?.trim().isNotEmpty == true
            ? account.phone!.trim()
            : 'Account';
  }

  String get initials {
    final parts = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'A';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'.toUpperCase();
  }
}

class ProfileUpdateRequest {
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? preferredName;
  final String? sexAtBirth;
  final String? genderIdentity;
  final String? dateOfBirth;
  final String? maritalStatus;
  final String? nationality;
  final String? occupation;
  final String? preferredLanguage;
  final String? email;
  final String? phone;
  final String? address;
  final String? emergencyContactName;
  final String? emergencyContactPhone;

  const ProfileUpdateRequest({
    this.firstName,
    this.middleName,
    this.lastName,
    this.preferredName,
    this.sexAtBirth,
    this.genderIdentity,
    this.dateOfBirth,
    this.maritalStatus,
    this.nationality,
    this.occupation,
    this.preferredLanguage,
    this.email,
    this.phone,
    this.address,
    this.emergencyContactName,
    this.emergencyContactPhone,
  });

  Map<String, dynamic> toJson() {
    return {
      // --- ADDED BOTH FORMATS TO ENSURE SUPABASE CATCHES THEM ---
      
      if (firstName != null) 'firstName': firstName!.trim(),
      if (firstName != null) 'first_name': firstName!.trim(),

      if (middleName != null) 'middleName': middleName!.trim().isEmpty ? null : middleName!.trim(),
      if (middleName != null) 'middle_name': middleName!.trim().isEmpty ? null : middleName!.trim(),

      if (lastName != null) 'lastName': lastName!.trim().isEmpty ? null : lastName!.trim(),
      if (lastName != null) 'last_name': lastName!.trim().isEmpty ? null : lastName!.trim(),

      if (preferredName != null) 'preferredName': preferredName!.trim().isEmpty ? null : preferredName!.trim(),
      if (preferredName != null) 'preferred_name': preferredName!.trim().isEmpty ? null : preferredName!.trim(),

      if (sexAtBirth != null) 'sexAtBirth': sexAtBirth!.trim().isEmpty ? null : sexAtBirth!.trim(),
      if (sexAtBirth != null) 'sex_at_birth': sexAtBirth!.trim().isEmpty ? null : sexAtBirth!.trim(),

      if (genderIdentity != null) 'genderIdentity': genderIdentity!.trim().isEmpty ? null : genderIdentity!.trim(),
      if (genderIdentity != null) 'gender_identity': genderIdentity!.trim().isEmpty ? null : genderIdentity!.trim(),

      if (dateOfBirth != null) 'dateOfBirth': dateOfBirth,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,

      if (maritalStatus != null) 'maritalStatus': maritalStatus!.trim().isEmpty ? null : maritalStatus!.trim(),
      if (maritalStatus != null) 'marital_status': maritalStatus!.trim().isEmpty ? null : maritalStatus!.trim(),

      if (nationality != null) 'nationality': nationality!.trim().isEmpty ? null : nationality!.trim(),
      
      if (occupation != null) 'occupation': occupation!.trim().isEmpty ? null : occupation!.trim(),

      if (preferredLanguage != null) 'preferredLanguage': preferredLanguage!.trim().isEmpty ? null : preferredLanguage!.trim(),
      if (preferredLanguage != null) 'preferred_language': preferredLanguage!.trim().isEmpty ? null : preferredLanguage!.trim(),

      if (email != null && email!.trim().isNotEmpty) 'email': email!.trim(),
      if (phone != null && phone!.trim().isNotEmpty) 'phone': phone!.trim(),

      if (address != null) 'address': address!.trim().isEmpty ? null : address!.trim(),

      if (emergencyContactName != null) 'emergencyContactName': emergencyContactName!.trim().isEmpty ? null : emergencyContactName!.trim(),
      if (emergencyContactName != null) 'emergency_contact_name': emergencyContactName!.trim().isEmpty ? null : emergencyContactName!.trim(),

      if (emergencyContactPhone != null) 'emergencyContactPhone': emergencyContactPhone!.trim().isEmpty ? null : emergencyContactPhone!.trim(),
      if (emergencyContactPhone != null) 'emergency_contact_phone': emergencyContactPhone!.trim().isEmpty ? null : emergencyContactPhone!.trim(),
    };
  }
}

class ChangePasswordRequest {
  final String currentPassword;
  final String newPassword;
  final String confirmPassword;

  const ChangePasswordRequest({
    required this.currentPassword,
    required this.newPassword,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() => {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      };
}

class ProfileUpdateResult {
  final ProfileData profile;
  final String? emailPending;
  final String? phonePending;

  const ProfileUpdateResult({
    required this.profile,
    required this.emailPending,
    required this.phonePending,
  });

  factory ProfileUpdateResult.fromJson(Map<String, dynamic> json) {
    final profileJson = _map(json['profile']);
    if (profileJson == null) {
      throw const FormatException('Updated profile data is missing.');
    }

    final verification = _map(json['verification']);

    return ProfileUpdateResult(
      profile: ProfileData.fromJson(profileJson),
      emailPending: _string(verification?['emailPending']),
      phonePending: _string(verification?['phonePending']),
    );
  }
}

Map<String, dynamic>? _map(dynamic value) {
  if (value is Map) return Map<String, dynamic>.from(value);
  return null;
}

String? _string(dynamic value) {
  if (value is String && value.trim().isNotEmpty) return value.trim();
  return null;
}

int _int(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse('$value') ?? 0;
}

DateTime? _date(dynamic value) {
  final text = _string(value);
  return text == null ? null : DateTime.tryParse(text);
}