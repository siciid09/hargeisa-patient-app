import 'package:flutter/foundation.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// HEALTH MODELS — PRODUCTION
/// ============================================================
///
/// These models intentionally mirror the payload returned by:
///     GET /patients/me/health
///
/// No clinical/demo values are created in these models.
/// Missing database values remain null/empty.
///
/// The backend response currently contains:
/// patient, allergies, conditions, observations, medications,
/// labResults, encounters, appointments, admissions,
/// clinicalNotes and summary.
/// ============================================================

@immutable
class HealthOverview {
  final String patientId;
  final HealthPatient? patient;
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
    this.patient,
    this.allergies = const [],
    this.conditions = const [],
    this.observations = const [],
    this.medications = const [],
    this.labResults = const [],
    this.encounters = const [],
    this.appointments = const [],
    this.admissions = const [],
    this.clinicalNotes = const [],
    this.summary = const HealthSummary(),
  });

  factory HealthOverview.fromJson(Map<String, dynamic> json) {
    return HealthOverview(
      patientId: _string(json['patientId']) ??
          _string(json['patient_id']) ??
          '',
      patient: _map(json['patient']) == null
          ? null
          : HealthPatient.fromJson(_map(json['patient'])!),
      allergies: _list(json['allergies'])
          .map(HealthAllergy.fromJson)
          .toList(growable: false),
      conditions: _list(json['conditions'])
          .map(HealthCondition.fromJson)
          .toList(growable: false),
      observations: _list(json['observations'])
          .map(HealthObservation.fromJson)
          .toList(growable: false),
      medications: _list(json['medications'])
          .map(HealthMedication.fromJson)
          .toList(growable: false),
      labResults: _list(json['labResults'] ?? json['lab_results'])
          .map(HealthLabResult.fromJson)
          .toList(growable: false),
      encounters: _list(json['encounters'])
          .map(HealthEncounter.fromJson)
          .toList(growable: false),
      appointments: _list(json['appointments'])
          .map(HealthAppointment.fromJson)
          .toList(growable: false),
      admissions: _list(json['admissions'])
          .map(HealthAdmission.fromJson)
          .toList(growable: false),
      clinicalNotes: _list(
        json['clinicalNotes'] ?? json['clinical_notes'],
      ).map(HealthClinicalNote.fromJson).toList(growable: false),
      summary: _map(json['summary']) == null
          ? const HealthSummary()
          : HealthSummary.fromJson(_map(json['summary'])!),
    );
  }

  int get allergyCount => allergies.length;
  int get conditionCount => conditions.length;
  int get observationCount => observations.length;
  int get medicationCount => medications.length;
  int get labResultCount => labResults.length;
  int get encounterCount => encounters.length;
  int get appointmentCount => appointments.length;
  int get admissionCount => admissions.length;
  int get clinicalNoteCount => clinicalNotes.length;

  String get patientDisplayName {
    final value = patient?.displayName;
    return value == null || value.trim().isEmpty
        ? 'Patient'
        : value;
  }
}

@immutable
class HealthPatient {
  final String id;
  final String? organizationId;
  final String? medicalRecordNumber;
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? preferredName;
  final String? sexAtBirth;
  final String? genderIdentity;
  final DateTime? dateOfBirth;
  final bool dateOfBirthEstimated;
  final String? maritalStatus;
  final String? nationality;
  final String? occupation;
  final String? preferredLanguage;
  final String? bloodGroup;
  final String? rhesusFactor;
  final bool deceased;
  final DateTime? deceasedAt;
  final String? photoStoragePath;
  final String? status;
  final String? mergedIntoPatientId;
  final Map<String, dynamic> metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HealthPatient({
    required this.id,
    this.organizationId,
    this.medicalRecordNumber,
    this.firstName,
    this.middleName,
    this.lastName,
    this.preferredName,
    this.sexAtBirth,
    this.genderIdentity,
    this.dateOfBirth,
    this.dateOfBirthEstimated = false,
    this.maritalStatus,
    this.nationality,
    this.occupation,
    this.preferredLanguage,
    this.bloodGroup,
    this.rhesusFactor,
    this.deceased = false,
    this.deceasedAt,
    this.photoStoragePath,
    this.status,
    this.mergedIntoPatientId,
    this.metadata = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory HealthPatient.fromJson(Map<String, dynamic> json) {
    return HealthPatient(
      id: _string(json['id']) ?? '',
      organizationId: _string(json['organization_id'] ?? json['organizationId']),
      medicalRecordNumber: _string(
        json['medical_record_number'] ?? json['medicalRecordNumber'],
      ),
      firstName: _string(json['first_name'] ?? json['firstName']),
      middleName: _string(json['middle_name'] ?? json['middleName']),
      lastName: _string(json['last_name'] ?? json['lastName']),
      preferredName: _string(
        json['preferred_name'] ?? json['preferredName'],
      ),
      sexAtBirth: _string(
        json['sex_at_birth'] ?? json['sexAtBirth'],
      ),
      genderIdentity: _string(
        json['gender_identity'] ?? json['genderIdentity'],
      ),
      dateOfBirth: _date(
        json['date_of_birth'] ?? json['dateOfBirth'],
      ),
      dateOfBirthEstimated: _bool(
        json['date_of_birth_estimated'] ??
            json['dateOfBirthEstimated'],
      ),
      maritalStatus: _string(
        json['marital_status'] ?? json['maritalStatus'],
      ),
      nationality: _string(json['nationality']),
      occupation: _string(json['occupation']),
      preferredLanguage: _string(
        json['preferred_language'] ?? json['preferredLanguage'],
      ),
      bloodGroup: _string(
        json['blood_group'] ?? json['bloodGroup'],
      ),
      rhesusFactor: _string(
        json['rhesus_factor'] ?? json['rhesusFactor'],
      ),
      deceased: _bool(json['deceased']),
      deceasedAt: _date(
        json['deceased_at'] ?? json['deceasedAt'],
      ),
      photoStoragePath: _string(
        json['photo_storage_path'] ?? json['photoStoragePath'],
      ),
      status: _string(json['status']),
      mergedIntoPatientId: _string(
        json['merged_into_patient_id'] ??
            json['mergedIntoPatientId'],
      ),
      metadata: _map(json['metadata']) ?? const {},
      createdAt: _date(json['created_at'] ?? json['createdAt']),
      updatedAt: _date(json['updated_at'] ?? json['updatedAt']),
    );
  }

  String get displayName {
    final preferred = preferredName?.trim();
    if (preferred != null && preferred.isNotEmpty) {
      return preferred;
    }

    final parts = <String>[
      if (_has(firstName)) firstName!,
      if (_has(middleName)) middleName!,
      if (_has(lastName)) lastName!,
    ];

    return parts.join(' ').trim();
  }
}

@immutable
class HealthAllergy {
  final String id;
  final String? patientId;
  final String? substance;
  final String? reaction;
  final String? severity;
  final String? status;
  final String? recordedBy;
  final DateTime? recordedAt;
  final Map<String, dynamic> metadata;

  const HealthAllergy({
    required this.id,
    this.patientId,
    this.substance,
    this.reaction,
    this.severity,
    this.status,
    this.recordedBy,
    this.recordedAt,
    this.metadata = const {},
  });

  factory HealthAllergy.fromJson(Map<String, dynamic> json) {
    return HealthAllergy(
      id: _string(json['id']) ?? '',
      patientId: _string(json['patient_id'] ?? json['patientId']),
      substance: _string(
        json['substance'] ??
            json['allergen'] ??
            json['allergen_name'] ??
            json['name'],
      ),
      reaction: _string(json['reaction']),
      severity: _string(json['severity']),
      status: _string(json['status']),
      recordedBy: _string(
        json['recorded_by'] ?? json['recordedBy'],
      ),
      recordedAt: _date(
        json['recorded_at'] ?? json['recordedAt'],
      ),
      metadata: _map(json['metadata']) ?? const {},
    );
  }

  String get title =>
      substance?.trim().isNotEmpty == true
          ? substance!.trim()
          : 'Unspecified allergen';
}

@immutable
class HealthCondition {
  final String id;
  final String? patientId;
  final String? code;
  final String? codeSystem;
  final String? name;
  final String? clinicalStatus;
  final String? verificationStatus;
  final String? category;
  final String? onsetText;
  final DateTime? onsetAt;
  final DateTime? recordedAt;
  final String? notes;
  final Map<String, dynamic> metadata;

  const HealthCondition({
    required this.id,
    this.patientId,
    this.code,
    this.codeSystem,
    this.name,
    this.clinicalStatus,
    this.verificationStatus,
    this.category,
    this.onsetText,
    this.onsetAt,
    this.recordedAt,
    this.notes,
    this.metadata = const {},
  });

  factory HealthCondition.fromJson(Map<String, dynamic> json) {
    return HealthCondition(
      id: _string(json['id']) ?? '',
      patientId: _string(json['patient_id'] ?? json['patientId']),
      code: _string(json['code']),
      codeSystem: _string(
        json['code_system'] ?? json['codeSystem'],
      ),
      name: _string(
        json['name'] ??
            json['condition_name'] ??
            json['display'],
      ),
      clinicalStatus: _string(
        json['clinical_status'] ?? json['clinicalStatus'],
      ),
      verificationStatus: _string(
        json['verification_status'] ??
            json['verificationStatus'],
      ),
      category: _string(json['category']),
      onsetText: _string(
        json['onset_text'] ?? json['onsetText'],
      ),
      onsetAt: _date(
        json['onset_at'] ?? json['onsetAt'],
      ),
      recordedAt: _date(
        json['recorded_at'] ?? json['recordedAt'],
      ),
      notes: _string(json['notes']),
      metadata: _map(json['metadata']) ?? const {},
    );
  }

  String get title =>
      name?.trim().isNotEmpty == true
          ? name!.trim()
          : code?.trim().isNotEmpty == true
              ? code!.trim()
              : 'Unspecified condition';
}

@immutable
class HealthObservation {
  final String id;
  final String? patientId;
  final String? encounterId;
  final String? observationCode;
  final String? code;
  final String? name;
  final String? valueText;
  final double? numericValue;
  final String? unit;
  final String? status;
  final String? interpretation;
  final DateTime? observedAt;
  final String? notes;
  final Map<String, dynamic> metadata;

  const HealthObservation({
    required this.id,
    this.patientId,
    this.encounterId,
    this.observationCode,
    this.code,
    this.name,
    this.valueText,
    this.numericValue,
    this.unit,
    this.status,
    this.interpretation,
    this.observedAt,
    this.notes,
    this.metadata = const {},
  });

  factory HealthObservation.fromJson(Map<String, dynamic> json) {
    return HealthObservation(
      id: _string(json['id']) ?? '',
      patientId: _string(json['patient_id'] ?? json['patientId']),
      encounterId: _string(
        json['encounter_id'] ?? json['encounterId'],
      ),
      observationCode: _string(
        json['observation_code'] ??
            json['observationCode'],
      ),
      code: _string(json['code']),
      name: _string(
        json['name'] ??
            json['observation_name'] ??
            json['display'],
      ),
      valueText: _string(
        json['value_text'] ??
            json['valueText'] ??
            json['result_text'],
      ),
      numericValue: _double(
        json['numeric_value'] ??
            json['numericValue'] ??
            json['value_numeric'],
      ),
      unit: _string(json['unit']),
      status: _string(json['status']),
      interpretation: _string(json['interpretation']),
      observedAt: _date(
        json['observed_at'] ?? json['observedAt'],
      ),
      notes: _string(json['notes']),
      metadata: _map(json['metadata']) ?? const {},
    );
  }

  String get title =>
      name?.trim().isNotEmpty == true
          ? name!.trim()
          : observationCode?.trim().isNotEmpty == true
              ? observationCode!.trim()
              : code?.trim().isNotEmpty == true
                  ? code!.trim()
                  : 'Observation';

  String get displayValue {
    if (valueText?.trim().isNotEmpty == true) {
      return valueText!.trim();
    }

    if (numericValue != null) {
      final number = numericValue!.toString();
      return unit?.trim().isNotEmpty == true
          ? '$number ${unit!.trim()}'
          : number;
    }

    return 'No recorded value';
  }
}

@immutable
class HealthMedication {
  final String id;
  final String? patientId;
  final String? encounterId;
  final String? medicationId;
  final String? prescriptionNumber;
  final String? medicationName;
  final String? genericName;
  final String? brandName;
  final String? strength;
  final String? dosageForm;
  final String? route;
  final String? frequencyText;
  final double? frequencyPerDay;
  final String? doseText;
  final double? doseQuantity;
  final String? doseUnit;
  final int? durationDays;
  final double? quantityPrescribed;
  final int? refillsAllowed;
  final String? status;
  final String? intent;
  final String? priority;
  final bool asNeeded;
  final String? asNeededReason;
  final String? instructions;
  final String? reason;
  final DateTime? authoredAt;
  final DateTime? startAt;
  final DateTime? endAt;
  final DateTime? discontinuedAt;
  final String? discontinuationReason;
  final Map<String, dynamic> metadata;

  const HealthMedication({
    required this.id,
    this.patientId,
    this.encounterId,
    this.medicationId,
    this.prescriptionNumber,
    this.medicationName,
    this.genericName,
    this.brandName,
    this.strength,
    this.dosageForm,
    this.route,
    this.frequencyText,
    this.frequencyPerDay,
    this.doseText,
    this.doseQuantity,
    this.doseUnit,
    this.durationDays,
    this.quantityPrescribed,
    this.refillsAllowed,
    this.status,
    this.intent,
    this.priority,
    this.asNeeded = false,
    this.asNeededReason,
    this.instructions,
    this.reason,
    this.authoredAt,
    this.startAt,
    this.endAt,
    this.discontinuedAt,
    this.discontinuationReason,
    this.metadata = const {},
  });

  factory HealthMedication.fromJson(
    Map<String, dynamic> json,
  ) {
    return HealthMedication(
      id: _string(json['id']) ?? '',
      patientId: _string(json['patient_id'] ?? json['patientId']),
      encounterId: _string(
        json['encounter_id'] ?? json['encounterId'],
      ),
      medicationId: _string(
        json['medication_id'] ?? json['medicationId'],
      ),
      prescriptionNumber: _string(
        json['prescription_number'] ??
            json['prescriptionNumber'],
      ),
      medicationName: _string(
        json['medication_name'] ??
            json['medicationName'] ??
            json['name'],
      ),
      genericName: _string(
        json['generic_name'] ?? json['genericName'],
      ),
      brandName: _string(
        json['brand_name'] ?? json['brandName'],
      ),
      strength: _string(json['strength']),
      dosageForm: _string(
        json['dosage_form'] ?? json['dosageForm'],
      ),
      route: _string(json['route']),
      frequencyText: _string(
        json['frequency_text'] ?? json['frequencyText'],
      ),
      frequencyPerDay: _double(
        json['frequency_per_day'] ??
            json['frequencyPerDay'],
      ),
      doseText: _string(
        json['dose_text'] ?? json['doseText'],
      ),
      doseQuantity: _double(
        json['dose_quantity'] ?? json['doseQuantity'],
      ),
      doseUnit: _string(
        json['dose_unit'] ?? json['doseUnit'],
      ),
      durationDays: _int(
        json['duration_days'] ?? json['durationDays'],
      ),
      quantityPrescribed: _double(
        json['quantity_prescribed'] ??
            json['quantityPrescribed'],
      ),
      refillsAllowed: _int(
        json['refills_allowed'] ?? json['refillsAllowed'],
      ),
      status: _string(json['status']),
      intent: _string(json['intent']),
      priority: _string(json['priority']),
      asNeeded: _bool(
        json['as_needed'] ?? json['asNeeded'],
      ),
      asNeededReason: _string(
        json['as_needed_reason'] ??
            json['asNeededReason'],
      ),
      instructions: _string(json['instructions']),
      reason: _string(json['reason']),
      authoredAt: _date(
        json['authored_at'] ?? json['authoredAt'],
      ),
      startAt: _date(
        json['start_at'] ?? json['startAt'],
      ),
      endAt: _date(
        json['end_at'] ?? json['endAt'],
      ),
      discontinuedAt: _date(
        json['discontinued_at'] ??
            json['discontinuedAt'],
      ),
      discontinuationReason: _string(
        json['discontinuation_reason'] ??
            json['discontinuationReason'],
      ),
      metadata: _map(json['metadata']) ?? const {},
    );
  }

  String get title {
    final candidates = [
      medicationName,
      genericName,
      brandName,
      medicationId,
    ];

    for (final value in candidates) {
      if (value?.trim().isNotEmpty == true) {
        return value!.trim();
      }
    }

    return 'Medication';
  }

  String get doseDisplay {
    if (doseText?.trim().isNotEmpty == true) {
      return doseText!.trim();
    }

    if (doseQuantity != null) {
      final value = doseQuantity!.toString();
      return doseUnit?.trim().isNotEmpty == true
          ? '$value ${doseUnit!.trim()}'
          : value;
    }

    return '';
  }

  bool get isActive {
    final value = status?.trim().toLowerCase();
    return value == 'active' || value == 'on-hold';
  }
}

@immutable
class HealthLabResult {
  final String id;
  final String? labOrderId;
  final String? specimenId;
  final String? patientId;
  final String? encounterId;
  final String? resultStatus;
  final String? testCode;
  final String? testName;
  final String? resultText;
  final double? numericValue;
  final String? unit;
  final String? referenceRange;
  final String? conclusion;
  final String? interpretation;
  final bool criticalResult;
  final DateTime? resultedAt;
  final DateTime? verifiedAt;
  final String? performedByStaffId;
  final String? verifiedByStaffId;
  final Map<String, dynamic> metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HealthLabResult({
    required this.id,
    this.labOrderId,
    this.specimenId,
    this.patientId,
    this.encounterId,
    this.resultStatus,
    this.testCode,
    this.testName,
    this.resultText,
    this.numericValue,
    this.unit,
    this.referenceRange,
    this.conclusion,
    this.interpretation,
    this.criticalResult = false,
    this.resultedAt,
    this.verifiedAt,
    this.performedByStaffId,
    this.verifiedByStaffId,
    this.metadata = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory HealthLabResult.fromJson(
    Map<String, dynamic> json,
  ) {
    return HealthLabResult(
      id: _string(json['id']) ?? '',
      labOrderId: _string(
        json['lab_order_id'] ?? json['labOrderId'],
      ),
      specimenId: _string(
        json['specimen_id'] ?? json['specimenId'],
      ),
      patientId: _string(
        json['patient_id'] ?? json['patientId'],
      ),
      encounterId: _string(
        json['encounter_id'] ?? json['encounterId'],
      ),
      resultStatus: _string(
        json['result_status'] ?? json['resultStatus'],
      ),
      testCode: _string(
        json['test_code'] ?? json['testCode'],
      ),
      testName: _string(
        json['test_name'] ??
            json['testName'] ??
            json['name'],
      ),
      resultText: _string(
        json['result_text'] ?? json['resultText'],
      ),
      numericValue: _double(
        json['numeric_value'] ??
            json['numericValue'],
      ),
      unit: _string(json['unit']),
      referenceRange: _string(
        json['reference_range'] ??
            json['referenceRange'],
      ),
      conclusion: _string(json['conclusion']),
      interpretation: _string(
        json['interpretation'],
      ),
      criticalResult: _bool(
        json['critical_result'] ??
            json['criticalResult'],
      ),
      resultedAt: _date(
        json['resulted_at'] ?? json['resultedAt'],
      ),
      verifiedAt: _date(
        json['verified_at'] ?? json['verifiedAt'],
      ),
      performedByStaffId: _string(
        json['performed_by_staff_id'] ??
            json['performedByStaffId'],
      ),
      verifiedByStaffId: _string(
        json['verified_by_staff_id'] ??
            json['verifiedByStaffId'],
      ),
      metadata: _map(json['metadata']) ?? const {},
      createdAt: _date(
        json['created_at'] ?? json['createdAt'],
      ),
      updatedAt: _date(
        json['updated_at'] ?? json['updatedAt'],
      ),
    );
  }

  String get title =>
      testName?.trim().isNotEmpty == true
          ? testName!.trim()
          : testCode?.trim().isNotEmpty == true
              ? testCode!.trim()
              : 'Laboratory result';

  String get valueDisplay {
    if (resultText?.trim().isNotEmpty == true) {
      return resultText!.trim();
    }

    if (numericValue != null) {
      final value = numericValue!.toString();
      return unit?.trim().isNotEmpty == true
          ? '$value ${unit!.trim()}'
          : value;
    }

    return 'Result recorded';
  }
}

@immutable
class HealthEncounter {
  final String id;
  final String? facilityId;
  final String? patientId;
  final String? appointmentId;
  final String? encounterNumber;
  final String? encounterType;
  final String? serviceType;
  final String? departmentId;
  final String? locationId;
  final String? attendingStaffId;
  final String? status;
  final String? priority;
  final String? reasonForVisit;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final String? dischargeDisposition;
  final String? createdBy;
  final Map<String, dynamic> metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HealthEncounter({
    required this.id,
    this.facilityId,
    this.patientId,
    this.appointmentId,
    this.encounterNumber,
    this.encounterType,
    this.serviceType,
    this.departmentId,
    this.locationId,
    this.attendingStaffId,
    this.status,
    this.priority,
    this.reasonForVisit,
    this.startedAt,
    this.endedAt,
    this.dischargeDisposition,
    this.createdBy,
    this.metadata = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory HealthEncounter.fromJson(
    Map<String, dynamic> json,
  ) {
    return HealthEncounter(
      id: _string(json['id']) ?? '',
      facilityId: _string(
        json['facility_id'] ?? json['facilityId'],
      ),
      patientId: _string(
        json['patient_id'] ?? json['patientId'],
      ),
      appointmentId: _string(
        json['appointment_id'] ?? json['appointmentId'],
      ),
      encounterNumber: _string(
        json['encounter_number'] ??
            json['encounterNumber'],
      ),
      encounterType: _string(
        json['encounter_type'] ?? json['encounterType'],
      ),
      serviceType: _string(
        json['service_type'] ?? json['serviceType'],
      ),
      departmentId: _string(
        json['department_id'] ?? json['departmentId'],
      ),
      locationId: _string(
        json['location_id'] ?? json['locationId'],
      ),
      attendingStaffId: _string(
        json['attending_staff_id'] ??
            json['attendingStaffId'],
      ),
      status: _string(json['status']),
      priority: _string(json['priority']),
      reasonForVisit: _string(
        json['reason_for_visit'] ??
            json['reasonForVisit'],
      ),
      startedAt: _date(
        json['started_at'] ?? json['startedAt'],
      ),
      endedAt: _date(
        json['ended_at'] ?? json['endedAt'],
      ),
      dischargeDisposition: _string(
        json['discharge_disposition'] ??
            json['dischargeDisposition'],
      ),
      createdBy: _string(
        json['created_by'] ?? json['createdBy'],
      ),
      metadata: _map(json['metadata']) ?? const {},
      createdAt: _date(
        json['created_at'] ?? json['createdAt'],
      ),
      updatedAt: _date(
        json['updated_at'] ?? json['updatedAt'],
      ),
    );
  }

  String get title {
    final value = encounterType?.trim();
    if (value != null && value.isNotEmpty) {
      return _humanize(value);
    }

    final service = serviceType?.trim();
    if (service != null && service.isNotEmpty) {
      return _humanize(service);
    }

    return 'Clinical encounter';
  }
}

@immutable
class HealthAppointment {
  final String id;
  final String? facilityId;
  final String? patientId;
  final String? departmentId;
  final String? providerStaffId;
  final String? locationId;
  final String? appointmentType;
  final String? serviceCode;
  final String? reason;
  final String? status;
  final String? priority;
  final DateTime? scheduledAt;
  final DateTime? scheduledEnd;
  final DateTime? arrivedAt;
  final DateTime? checkedInAt;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  final String? createdBy;
  final Map<String, dynamic> metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? departmentName;
  final String? providerFirstName;
  final String? providerMiddleName;
  final String? providerLastName;
  final String? facilityName;

  const HealthAppointment({
    required this.id,
    this.facilityId,
    this.patientId,
    this.departmentId,
    this.providerStaffId,
    this.locationId,
    this.appointmentType,
    this.serviceCode,
    this.reason,
    this.status,
    this.priority,
    this.scheduledAt,
    this.scheduledEnd,
    this.arrivedAt,
    this.checkedInAt,
    this.cancelledAt,
    this.cancellationReason,
    this.createdBy,
    this.metadata = const {},
    this.createdAt,
    this.updatedAt,
    this.departmentName,
    this.providerFirstName,
    this.providerMiddleName,
    this.providerLastName,
    this.facilityName,
  });

  factory HealthAppointment.fromJson(
    Map<String, dynamic> json,
  ) {
    final provider = _map(json['provider']);
    final department = _map(json['department']);
    final facility = _map(json['facility']);

    return HealthAppointment(
      id: _string(json['id']) ?? '',
      facilityId: _string(
        json['facility_id'] ?? json['facilityId'],
      ),
      patientId: _string(
        json['patient_id'] ?? json['patientId'],
      ),
      departmentId: _string(
        json['department_id'] ?? json['departmentId'],
      ),
      providerStaffId: _string(
        json['provider_staff_id'] ??
            json['providerStaffId'],
      ),
      locationId: _string(
        json['location_id'] ?? json['locationId'],
      ),
      appointmentType: _string(
        json['appointment_type'] ??
            json['appointmentType'] ??
            json['type'],
      ),
      serviceCode: _string(
        json['service_code'] ?? json['serviceCode'],
      ),
      reason: _string(json['reason']),
      status: _string(json['status']),
      priority: _string(json['priority']),
      scheduledAt: _date(
        json['scheduled_start'] ??
            json['scheduledAt'] ??
            json['scheduled_at'] ??
            json['appointmentDateTime'] ??
            json['appointment_datetime'],
      ),
      scheduledEnd: _date(
        json['scheduled_end'] ??
            json['scheduledEnd'],
      ),
      arrivedAt: _date(
        json['arrived_at'] ?? json['arrivedAt'],
      ),
      checkedInAt: _date(
        json['checked_in_at'] ??
            json['checkedInAt'],
      ),
      cancelledAt: _date(
        json['cancelled_at'] ??
            json['cancelledAt'],
      ),
      cancellationReason: _string(
        json['cancellation_reason'] ??
            json['cancellationReason'],
      ),
      createdBy: _string(
        json['created_by'] ?? json['createdBy'],
      ),
      metadata: _map(json['metadata']) ?? const {},
      createdAt: _date(
        json['created_at'] ?? json['createdAt'],
      ),
      updatedAt: _date(
        json['updated_at'] ?? json['updatedAt'],
      ),
      departmentName: _string(
        json['department_name'] ??
            json['departmentName'] ??
            department?['name'],
      ),
      providerFirstName: _string(
        json['provider_first_name'] ??
            json['providerFirstName'] ??
            provider?['first_name'] ??
            provider?['firstName'],
      ),
      providerMiddleName: _string(
        json['provider_middle_name'] ??
            json['providerMiddleName'] ??
            provider?['middle_name'] ??
            provider?['middleName'],
      ),
      providerLastName: _string(
        json['provider_last_name'] ??
            json['providerLastName'] ??
            provider?['last_name'] ??
            provider?['lastName'],
      ),
      facilityName: _string(
        json['facility_name'] ??
            json['facilityName'] ??
            facility?['name'],
      ),
    );
  }

  String get providerName {
    final parts = <String>[
      if (_has(providerFirstName)) providerFirstName!,
      if (_has(providerMiddleName)) providerMiddleName!,
      if (_has(providerLastName)) providerLastName!,
    ];

    return parts.join(' ').trim();
  }

  String get displayDepartment =>
      departmentName?.trim().isNotEmpty == true
          ? departmentName!.trim()
          : 'Department not specified';

  String get displayFacility =>
      facilityName?.trim().isNotEmpty == true
          ? facilityName!.trim()
          : 'Facility not specified';

  bool get isEligibleUpcoming {
    final date = scheduledAt;
    if (date == null) return false;
    if (!date.isAfter(DateTime.now())) return false;

    final value = status?.trim().toLowerCase();
    if (value == 'cancelled' ||
        value == 'canceled' ||
        value == 'completed' ||
        value == 'no_show' ||
        value == 'noshow') {
      return false;
    }

    return true;
  }

  bool get isBooked =>
      status?.trim().toLowerCase() == 'booked';

  bool get isCancelled {
    final value = status?.trim().toLowerCase();
    return value == 'cancelled' || value == 'canceled';
  }
}

@immutable
class HealthAdmission {
  final String id;
  final String? encounterId;
  final String? patientId;
  final String? admissionNumber;
  final String? admittedByStaffId;
  final String? admissionType;
  final String? admissionSource;
  final String? admissionReason;
  final DateTime? admittedAt;
  final DateTime? expectedDischargeAt;
  final DateTime? dischargedAt;
  final String? dischargeDisposition;
  final String? status;
  final Map<String, dynamic> metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HealthAdmission({
    required this.id,
    this.encounterId,
    this.patientId,
    this.admissionNumber,
    this.admittedByStaffId,
    this.admissionType,
    this.admissionSource,
    this.admissionReason,
    this.admittedAt,
    this.expectedDischargeAt,
    this.dischargedAt,
    this.dischargeDisposition,
    this.status,
    this.metadata = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory HealthAdmission.fromJson(
    Map<String, dynamic> json,
  ) {
    return HealthAdmission(
      id: _string(json['id']) ?? '',
      encounterId: _string(
        json['encounter_id'] ?? json['encounterId'],
      ),
      patientId: _string(
        json['patient_id'] ?? json['patientId'],
      ),
      admissionNumber: _string(
        json['admission_number'] ??
            json['admissionNumber'],
      ),
      admittedByStaffId: _string(
        json['admitted_by_staff_id'] ??
            json['admittedByStaffId'],
      ),
      admissionType: _string(
        json['admission_type'] ??
            json['admissionType'],
      ),
      admissionSource: _string(
        json['admission_source'] ??
            json['admissionSource'],
      ),
      admissionReason: _string(
        json['admission_reason'] ??
            json['admissionReason'],
      ),
      admittedAt: _date(
        json['admitted_at'] ?? json['admittedAt'],
      ),
      expectedDischargeAt: _date(
        json['expected_discharge_at'] ??
            json['expectedDischargeAt'],
      ),
      dischargedAt: _date(
        json['discharged_at'] ??
            json['dischargedAt'],
      ),
      dischargeDisposition: _string(
        json['discharge_disposition'] ??
            json['dischargeDisposition'],
      ),
      status: _string(json['status']),
      metadata: _map(json['metadata']) ?? const {},
      createdAt: _date(
        json['created_at'] ?? json['createdAt'],
      ),
      updatedAt: _date(
        json['updated_at'] ?? json['updatedAt'],
      ),
    );
  }

  bool get isActive {
    final value = status?.trim().toLowerCase();
    return value == 'active' ||
        value == 'admitted' ||
        value == 'in_progress';
  }
}

@immutable
class HealthClinicalNote {
  final String id;
  final String? patientId;
  final String? encounterId;
  final String? authorStaffId;
  final String? noteType;
  final String? title;
  final String? body;
  final String? status;
  final DateTime? signedAt;
  final String? signedBy;
  final String? amendedFromNoteId;
  final bool confidential;
  final Map<String, dynamic> metadata;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HealthClinicalNote({
    required this.id,
    this.patientId,
    this.encounterId,
    this.authorStaffId,
    this.noteType,
    this.title,
    this.body,
    this.status,
    this.signedAt,
    this.signedBy,
    this.amendedFromNoteId,
    this.confidential = false,
    this.metadata = const {},
    this.createdAt,
    this.updatedAt,
  });

  factory HealthClinicalNote.fromJson(
    Map<String, dynamic> json,
  ) {
    return HealthClinicalNote(
      id: _string(json['id']) ?? '',
      patientId: _string(
        json['patient_id'] ?? json['patientId'],
      ),
      encounterId: _string(
        json['encounter_id'] ?? json['encounterId'],
      ),
      authorStaffId: _string(
        json['author_staff_id'] ??
            json['authorStaffId'],
      ),
      noteType: _string(
        json['note_type'] ?? json['noteType'],
      ),
      title: _string(json['title']),
      body: _string(json['body']),
      status: _string(json['status']),
      signedAt: _date(
        json['signed_at'] ?? json['signedAt'],
      ),
      signedBy: _string(
        json['signed_by'] ?? json['signedBy'],
      ),
      amendedFromNoteId: _string(
        json['amended_from_note_id'] ??
            json['amendedFromNoteId'],
      ),
      confidential: _bool(json['confidential']),
      metadata: _map(json['metadata']) ?? const {},
      createdAt: _date(
        json['created_at'] ?? json['createdAt'],
      ),
      updatedAt: _date(
        json['updated_at'] ?? json['updatedAt'],
      ),
    );
  }

  String get displayTitle =>
      title?.trim().isNotEmpty == true
          ? title!.trim()
          : noteType?.trim().isNotEmpty == true
              ? _humanize(noteType!)
              : 'Clinical note';
}

/// Summary counts returned by the health endpoint.
@immutable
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
    this.allergyCount = 0,
    this.conditionCount = 0,
    this.observationCount = 0,
    this.medicationCount = 0,
    this.labResultCount = 0,
    this.encounterCount = 0,
    this.appointmentCount = 0,
    this.admissionCount = 0,
    this.clinicalNoteCount = 0,
  });

  factory HealthSummary.fromJson(
    Map<String, dynamic> json,
  ) {
    return HealthSummary(
      allergyCount: _int(json['allergyCount']) ?? 0,
      conditionCount: _int(json['conditionCount']) ?? 0,
      observationCount:
          _int(json['observationCount']) ?? 0,
      medicationCount:
          _int(json['medicationCount']) ?? 0,
      labResultCount:
          _int(json['labResultCount']) ?? 0,
      encounterCount:
          _int(json['encounterCount']) ?? 0,
      appointmentCount:
          _int(json['appointmentCount']) ?? 0,
      admissionCount:
          _int(json['admissionCount']) ?? 0,
      clinicalNoteCount:
          _int(json['clinicalNoteCount']) ?? 0,
    );
  }
}

/// ============================================================
/// SAFE JSON HELPERS
/// ============================================================

Map<String, dynamic>? _map(dynamic value) {
  if (value is Map<String, dynamic>) {
    return value;
  }

  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }

  return null;
}

List<Map<String, dynamic>> _list(dynamic value) {
  if (value is! List) {
    return const [];
  }

  return value
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList(growable: false);
}

String? _string(dynamic value) {
  if (value == null) return null;
  final result = value.toString().trim();
  return result.isEmpty ? null : result;
}

bool _bool(dynamic value) {
  if (value is bool) return value;

  if (value is num) {
    return value != 0;
  }

  final normalized = value?.toString().trim().toLowerCase();

  return normalized == 'true' ||
      normalized == '1' ||
      normalized == 'yes';
}

int? _int(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();

  return int.tryParse(value.toString().trim());
}

double? _double(dynamic value) {
  if (value == null) return null;
  if (value is double) return value;
  if (value is num) return value.toDouble();

  return double.tryParse(value.toString().trim());
}

DateTime? _date(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;

  final text = value.toString().trim();
  if (text.isEmpty) return null;

  return DateTime.tryParse(text);
}

bool _has(String? value) =>
    value != null && value.trim().isNotEmpty;

String _humanize(String value) {
  final normalized = value
      .replaceAll('_', ' ')
      .replaceAll('-', ' ')
      .trim();

  if (normalized.isEmpty) return value;

  return normalized
      .split(RegExp(r'\s+'))
      .map(
        (word) => word.isEmpty
            ? word
            : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
      )
      .join(' ');
}
