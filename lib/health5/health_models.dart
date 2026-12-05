class HealthOverview {
  final String patientId;
  final PatientHealthPatient? patient;
  final List<HealthAllergy> allergies;
  final List<HealthCondition> conditions;
  final List<HealthObservation> observations;
  final List<HealthMedication> medications;
  final List<HealthLabResult> labResults;
  final List<HealthEncounter> encounters;
  final List<HealthAppointment> appointments;
  final List<HealthAdmission> admissions;
  final List<HealthClinicalNote> clinicalNotes;
  final HealthSummary summary;

  const HealthOverview({
    required this.patientId,
    required this.patient,
    required this.allergies,
    required this.conditions,
    required this.observations,
    required this.medications,
    required this.labResults,
    required this.encounters,
    required this.appointments,
    required this.admissions,
    required this.clinicalNotes,
    required this.summary,
  });

  factory HealthOverview.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>> list(String key) {
      final value = json[key];
      if (value is! List) return const [];
      return value
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }

    final patientJson = json['patient'];
    final summaryJson = json['summary'];

    return HealthOverview(
      patientId: _string(json['patientId']),
      patient: patientJson is Map
          ? PatientHealthPatient.fromJson(
              Map<String, dynamic>.from(patientJson),
            )
          : null,
      allergies: list('allergies').map(HealthAllergy.fromJson).toList(),
      conditions: list('conditions').map(HealthCondition.fromJson).toList(),
      observations: list('observations').map(HealthObservation.fromJson).toList(),
      medications: list('medications').map(HealthMedication.fromJson).toList(),
      labResults: list('labResults').map(HealthLabResult.fromJson).toList(),
      encounters: list('encounters').map(HealthEncounter.fromJson).toList(),
      appointments: list('appointments').map(HealthAppointment.fromJson).toList(),
      admissions: list('admissions').map(HealthAdmission.fromJson).toList(),
      clinicalNotes: list('clinicalNotes').map(HealthClinicalNote.fromJson).toList(),
      summary: summaryJson is Map
          ? HealthSummary.fromJson(Map<String, dynamic>.from(summaryJson))
          : HealthSummary.fromLists(
              allergies: list('allergies').length,
              conditions: list('conditions').length,
              observations: list('observations').length,
              medications: list('medications').length,
              labResults: list('labResults').length,
              encounters: list('encounters').length,
              appointments: list('appointments').length,
              admissions: list('admissions').length,
              clinicalNotes: list('clinicalNotes').length,
            ),
    );
  }
}

class PatientHealthPatient {
  final String id;
  final String? medicalRecordNumber;
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? preferredName;
  final String? sexAtBirth;
  final String? genderIdentity;
  final String? dateOfBirth;
  final String? bloodGroup;
  final String? rhesusFactor;
  final String? status;
  final bool deceased;

  const PatientHealthPatient({
    required this.id,
    this.medicalRecordNumber,
    this.firstName,
    this.middleName,
    this.lastName,
    this.preferredName,
    this.sexAtBirth,
    this.genderIdentity,
    this.dateOfBirth,
    this.bloodGroup,
    this.rhesusFactor,
    this.status,
    required this.deceased,
  });

  factory PatientHealthPatient.fromJson(Map<String, dynamic> j) {
    return PatientHealthPatient(
      id: _string(j['id']),
      medicalRecordNumber: _nullable(j['medical_record_number'] ?? j['medicalRecordNumber']),
      firstName: _nullable(j['first_name'] ?? j['firstName']),
      middleName: _nullable(j['middle_name'] ?? j['middleName']),
      lastName: _nullable(j['last_name'] ?? j['lastName']),
      preferredName: _nullable(j['preferred_name'] ?? j['preferredName']),
      sexAtBirth: _nullable(j['sex_at_birth'] ?? j['sexAtBirth']),
      genderIdentity: _nullable(j['gender_identity'] ?? j['genderIdentity']),
      dateOfBirth: _nullable(j['date_of_birth'] ?? j['dateOfBirth']),
      bloodGroup: _nullable(j['blood_group'] ?? j['bloodGroup']),
      rhesusFactor: _nullable(j['rhesus_factor'] ?? j['rhesusFactor']),
      status: _nullable(j['status']),
      deceased: j['deceased'] == true,
    );
  }

  String get displayName {
    final preferred = preferredName?.trim();
    if (preferred != null && preferred.isNotEmpty) return preferred;

    final parts = [
      firstName,
      middleName,
      lastName,
    ].where((e) => e != null && e!.trim().isNotEmpty).map((e) => e!.trim());

    final name = parts.join(' ');
    return name.isEmpty ? 'Patient' : name;
  }
}

class HealthAllergy {
  final Map<String, dynamic> raw;
  const HealthAllergy(this.raw);
  factory HealthAllergy.fromJson(Map<String, dynamic> j) => HealthAllergy(j);

  String get title => _first(raw, ['substance', 'allergen', 'code_display', 'name']) ?? 'Allergy';
  String get reaction => _first(raw, ['reaction', 'reaction_text', 'reactionText']) ?? '';
  String get severity => _first(raw, ['severity']) ?? '';
  String get status => _first(raw, ['status', 'clinical_status', 'clinicalStatus']) ?? '';
  String get date => formatDate(_first(raw, ['recorded_at', 'recordedAt']));
}

class HealthCondition {
  final Map<String, dynamic> raw;
  const HealthCondition(this.raw);
  factory HealthCondition.fromJson(Map<String, dynamic> j) => HealthCondition(j);

  String get title => _first(raw, ['code_display', 'display', 'name', 'condition_name', 'conditionName']) ?? 'Condition';
  String get status => _first(raw, ['clinical_status', 'clinicalStatus', 'status']) ?? '';
  String get verification => _first(raw, ['verification_status', 'verificationStatus']) ?? '';
  String get date => formatDate(_first(raw, ['recorded_at', 'recordedAt']));
}

class HealthObservation {
  final Map<String, dynamic> raw;
  const HealthObservation(this.raw);
  factory HealthObservation.fromJson(Map<String, dynamic> j) => HealthObservation(j);

  String get title => _first(raw, ['code_display', 'display', 'name', 'observation_name', 'observationName']) ?? 'Observation';
  String get value {
    final direct = _first(raw, ['value_text', 'valueText', 'value']);
    if (direct != null) return direct;
    final quantity = raw['value_quantity'] ?? raw['valueQuantity'];
    if (quantity is Map) {
      final v = quantity['value'];
      final unit = quantity['unit'];
      if (v != null && unit != null) return '$v $unit';
      if (v != null) return '$v';
    }
    return 'Recorded';
  }
  String get date => formatDateTime(_first(raw, ['observed_at', 'observedAt']));
  String get status => _first(raw, ['status', 'result_status', 'resultStatus']) ?? '';
}

class HealthMedication {
  final Map<String, dynamic> raw;
  const HealthMedication(this.raw);
  factory HealthMedication.fromJson(Map<String, dynamic> j) => HealthMedication(j);

  String get name =>
      _first(raw, ['medication_generic_name', 'medication_brand_name', 'medication_name', 'name']) ??
      'Medication';
  String get brand => _first(raw, ['medication_brand_name', 'brand_name', 'brandName']) ?? '';
  String get strength => _first(raw, ['medication_strength', 'strength']) ?? '';
  String get dose => _first(raw, ['dose_text', 'doseText']) ?? '';
  String get route => _first(raw, ['route']) ?? '';
  String get frequency => _first(raw, ['frequency_text', 'frequencyText']) ?? '';
  String get duration {
    final days = raw['duration_days'] ?? raw['durationDays'];
    return days == null ? '' : '$days days';
  }
  String get instructions => _first(raw, ['instructions', 'instruction']) ?? '';
  String get status => _first(raw, ['status']) ?? '';
  String get prescribedBy => _first(raw, ['requested_by_staff_name', 'prescribed_by', 'prescribedBy']) ?? '';
}

class HealthLabResult {
  final Map<String, dynamic> raw;
  const HealthLabResult(this.raw);
  factory HealthLabResult.fromJson(Map<String, dynamic> j) => HealthLabResult(j);

  String get title =>
      _first(raw, ['test_name', 'testName', 'analyte_name', 'analyteName', 'name', 'code_display', 'display']) ??
      'Laboratory result';
  String get value => _first(raw, ['result_text', 'resultText', 'value_text', 'valueText', 'result_value', 'resultValue']) ?? '';
  String get unit => _first(raw, ['unit', 'result_unit', 'resultUnit']) ?? '';
  String get referenceRange => _first(raw, ['reference_range', 'referenceRange']) ?? '';
  String get status => _first(raw, ['result_status', 'resultStatus', 'status']) ?? '';
  bool get critical => raw['critical_result'] == true || raw['criticalResult'] == true;
  String get date => formatDateTime(_first(raw, ['resulted_at', 'resultedAt']));
}

class HealthEncounter {
  final Map<String, dynamic> raw;
  const HealthEncounter(this.raw);
  factory HealthEncounter.fromJson(Map<String, dynamic> j) => HealthEncounter(j);

  String get type => _first(raw, ['encounter_type', 'encounterType', 'service_type', 'serviceType']) ?? 'Visit';
  String get reason => _first(raw, ['reason_for_visit', 'reasonForVisit', 'reason']) ?? '';
  String get status => _first(raw, ['status']) ?? '';
  String get department => _first(raw, ['department_name', 'departmentName']) ?? '';
  String get staff {
    final direct = _first(raw, ['attending_staff_name', 'attendingStaffName']);
    if (direct != null) return direct;
    return [
      raw['attending_staff_first_name'],
      raw['attending_staff_middle_name'],
      raw['attending_staff_last_name'],
    ].where((e) => e != null && '$e'.trim().isNotEmpty).join(' ').trim();
  }
  String get date => formatDateTime(_first(raw, ['started_at', 'startedAt']));
}

class HealthAppointment {
  final Map<String, dynamic> raw;
  const HealthAppointment(this.raw);
  factory HealthAppointment.fromJson(Map<String, dynamic> j) => HealthAppointment(j);

  String get status => _first(raw, ['status'])?.toLowerCase() ?? '';
  String get department => _first(raw, ['department_name', 'departmentName']) ?? '';
  String get facility => _first(raw, ['facility_name', 'facilityName']) ?? '';
  String get type => _first(raw, ['appointment_type', 'appointmentType', 'type']) ?? 'Appointment';
  String get provider {
    final direct = _first(raw, ['provider_name', 'providerName']);
    if (direct != null) return direct;
    return [
      raw['provider_first_name'],
      raw['provider_middle_name'],
      raw['provider_last_name'],
    ].where((e) => e != null && '$e'.trim().isNotEmpty).join(' ').trim();
  }
  DateTime? get scheduledAt => _date(raw['scheduled_start'] ?? raw['scheduledStart']);
  String get date => formatDateTime(_first(raw, ['scheduled_start', 'scheduledStart']));
  String get time => formatTime(scheduledAt);

  bool get isEligibleUpcoming {
    final d = scheduledAt;
    if (d == null || !d.isAfter(DateTime.now())) return false;
    return status == 'booked' || status == 'confirmed' || status == 'scheduled';
  }
}

class HealthAdmission {
  final Map<String, dynamic> raw;
  const HealthAdmission(this.raw);
  factory HealthAdmission.fromJson(Map<String, dynamic> j) => HealthAdmission(j);

  String get number => _first(raw, ['admission_number', 'admissionNumber']) ?? 'Admission';
  String get type => _first(raw, ['admission_type', 'admissionType']) ?? '';
  String get reason => _first(raw, ['admission_reason', 'admissionReason']) ?? '';
  String get status => _first(raw, ['status']) ?? '';
  String get disposition => _first(raw, ['discharge_disposition', 'dischargeDisposition']) ?? '';
  String get admittedAt => formatDateTime(_first(raw, ['admitted_at', 'admittedAt']));
  String get dischargedAt => formatDateTime(_first(raw, ['discharged_at', 'dischargedAt']));
  bool get active {
    final s = status.toLowerCase();
    return s == 'active' || s == 'admitted' || s == 'in_progress';
  }
}

class HealthClinicalNote {
  final Map<String, dynamic> raw;
  const HealthClinicalNote(this.raw);
  factory HealthClinicalNote.fromJson(Map<String, dynamic> j) => HealthClinicalNote(j);

  String get title => _first(raw, ['title', 'note_type', 'noteType']) ?? 'Clinical note';
  String get type => _first(raw, ['note_type', 'noteType']) ?? '';
  String get body => _first(raw, ['body', 'content']) ?? '';
  String get status => _first(raw, ['status']) ?? '';
  String get date => formatDateTime(_first(raw, ['created_at', 'createdAt']));
}

class HealthSummary {
  final int allergyCount;
  final int conditionCount;
  final int observationCount;
  final int medicationCount;
  final int labResultCount;
  final int encounterCount;
  final int appointmentCount;
  final int admissionCount;
  final int clinicalNoteCount;

  const HealthSummary({
    required this.allergyCount,
    required this.conditionCount,
    required this.observationCount,
    required this.medicationCount,
    required this.labResultCount,
    required this.encounterCount,
    required this.appointmentCount,
    required this.admissionCount,
    required this.clinicalNoteCount,
  });

  factory HealthSummary.fromJson(Map<String, dynamic> j) => HealthSummary(
    allergyCount: _int(j['allergyCount']),
    conditionCount: _int(j['conditionCount']),
    observationCount: _int(j['observationCount']),
    medicationCount: _int(j['medicationCount']),
    labResultCount: _int(j['labResultCount']),
    encounterCount: _int(j['encounterCount']),
    appointmentCount: _int(j['appointmentCount']),
    admissionCount: _int(j['admissionCount']),
    clinicalNoteCount: _int(j['clinicalNoteCount']),
  );

  factory HealthSummary.fromLists({
    required int allergies,
    required int conditions,
    required int observations,
    required int medications,
    required int labResults,
    required int encounters,
    required int appointments,
    required int admissions,
    required int clinicalNotes,
  }) => HealthSummary(
    allergyCount: allergies,
    conditionCount: conditions,
    observationCount: observations,
    medicationCount: medications,
    labResultCount: labResults,
    encounterCount: encounters,
    appointmentCount: appointments,
    admissionCount: admissions,
    clinicalNoteCount: clinicalNotes,
  );
}

String _string(dynamic value) => value?.toString() ?? '';
String? _nullable(dynamic value) {
  final s = value?.toString().trim();
  return s == null || s.isEmpty || s == 'null' ? null : s;
}
String? _first(Map<String, dynamic> j, List<String> keys) {
  for (final key in keys) {
    final value = _nullable(j[key]);
    if (value != null) return value;
  }
  return null;
}
int _int(dynamic value) => value is num ? value.toInt() : int.tryParse('$value') ?? 0;

DateTime? _date(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString())?.toLocal();
}

String formatDate(String? value) {
  return formatDateTime(value);
}

String formatDateTime(String? value) {
  final d = _date(value);
  if (d == null) return '';
  const months = [
    'Jan','Feb','Mar','Apr','May','Jun',
    'Jul','Aug','Sep','Oct','Nov','Dec'
  ];
  return '${months[d.month - 1]} ${d.day}, ${d.year}';
}

String formatTime(DateTime? d) {
  if (d == null) return '';
  final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final minute = d.minute.toString().padLeft(2, '0');
  return '$hour:$minute ${d.hour >= 12 ? 'PM' : 'AM'}';
}
