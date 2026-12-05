import 'package:flutter/foundation.dart';

import '../health/health_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// MEDICATIONS MODELS — PRODUCTION
/// ============================================================
///
/// Models used by the patient Medications feature.
///
/// Data source:
///     GET /patients/me/health
///
/// Medication records originate from:
///     hms.medication_requests
///     + hms.medications
///
/// IMPORTANT:
/// - No demo/fake medication records are created here.
/// - HealthMedication is defined centrally in health_models.dart.
/// - This file only provides medication-specific presentation
///   models and helpers.
/// ============================================================

/// Re-export the canonical health model so existing medication
/// files can continue to use HealthMedication through this file.
export '../health/health_models.dart' show HealthMedication;

/// ============================================================
/// MEDICATION SUMMARY
/// ============================================================

@immutable
class MedicationSummary {
  final int total;
  final int active;
  final int previous;
  final int asNeeded;
  final int withRefills;

  const MedicationSummary({
    this.total = 0,
    this.active = 0,
    this.previous = 0,
    this.asNeeded = 0,
    this.withRefills = 0,
  });

  bool get isEmpty => total == 0;

  factory MedicationSummary.fromJson(
    Map<String, dynamic> json,
  ) {
    return MedicationSummary(
      total:
          _int(
            json['total'] ??
                json['totalCount'],
          ) ??
          0,
      active:
          _int(
            json['active'] ??
                json['activeCount'],
          ) ??
          0,
      previous:
          _int(
            json['previous'] ??
                json['previousCount'],
          ) ??
          0,
      asNeeded:
          _int(
            json['asNeeded'] ??
                json['as_needed'] ??
                json['asNeededCount'],
          ) ??
          0,
      withRefills:
          _int(
            json['withRefills'] ??
                json['with_refills'] ??
                json['medicationsWithRefills'],
          ) ??
          0,
    );
  }

  factory MedicationSummary.fromMedications(
    List<HealthMedication> medications,
  ) {
    var active = 0;
    var previous = 0;
    var asNeeded = 0;
    var withRefills = 0;

    for (final medication in medications) {
      final viewModel = medication.viewModel;

      if (viewModel.isCurrent) {
        active++;
      } else {
        previous++;
      }

      if (medication.asNeeded) {
        asNeeded++;
      }

      if ((medication.refillsAllowed ?? 0) > 0) {
        withRefills++;
      }
    }

    return MedicationSummary(
      total: medications.length,
      active: active,
      previous: previous,
      asNeeded: asNeeded,
      withRefills: withRefills,
    );
  }
}

/// ============================================================
/// MEDICATION VIEW MODEL
/// ============================================================
///
/// Presentation-friendly representation of the canonical
/// HealthMedication record.
///
/// This class does NOT create clinical values.
/// It only provides convenient getters for the UI.
/// ============================================================

@immutable
class MedicationViewModel {
  final HealthMedication medication;

  const MedicationViewModel({
    required this.medication,
  });

  String get id => medication.id;

  String get name =>
      _firstAvailable(
        [
          medication.medicationName,
          medication.genericName,
          medication.brandName,
          medication.medicationId,
        ],
      ) ??
      'Medication';

  String? get genericName =>
      medication.genericName;

  String? get brandName =>
      medication.brandName;

  String? get strength =>
      medication.strength;

  String? get dosageForm =>
      medication.dosageForm;

  String? get route =>
      medication.route;

  String? get frequency =>
      medication.frequencyText;

  /// Real value from the canonical HealthMedication model.
  double? get frequencyPerDay =>
      medication.frequencyPerDay;

  String? get dose =>
      medication.doseText;

  double? get doseQuantity =>
      medication.doseQuantity;

  String? get doseUnit =>
      medication.doseUnit;

  int? get durationDays =>
      medication.durationDays;

  double? get quantityPrescribed =>
      medication.quantityPrescribed;

  int? get refillsAllowed =>
      medication.refillsAllowed;

  String? get status =>
      medication.status;

  String? get intent =>
      medication.intent;

  String? get priority =>
      medication.priority;

  bool get asNeeded =>
      medication.asNeeded;

  String? get asNeededReason =>
      medication.asNeededReason;

  String? get instructions =>
      medication.instructions;

  String? get reason =>
      medication.reason;

  DateTime? get authoredAt =>
      medication.authoredAt;

  DateTime? get startAt =>
      medication.startAt;

  DateTime? get endAt =>
      medication.endAt;

  DateTime? get discontinuedAt =>
      medication.discontinuedAt;

  String? get discontinuationReason =>
      medication.discontinuationReason;

  String? get prescriptionNumber =>
      medication.prescriptionNumber;

  String get displayStrength {
    final value = strength?.trim();

    return value == null || value.isEmpty
        ? ''
        : value;
  }

  String get displayForm {
    final value = dosageForm?.trim();

    return value == null || value.isEmpty
        ? ''
        : value;
  }

  String get displayDose {
    final value = dose?.trim();

    if (value != null && value.isNotEmpty) {
      return value;
    }

    if (doseQuantity != null) {
      final quantity =
          _formatNumber(doseQuantity!);

      if (doseUnit != null &&
          doseUnit!.trim().isNotEmpty) {
        return '$quantity ${doseUnit!.trim()}';
      }

      return quantity;
    }

    return '';
  }

  String get displayFrequency {
    final value = frequency?.trim();

    if (value != null && value.isNotEmpty) {
      return value;
    }

    if (frequencyPerDay != null) {
      final count =
          _formatNumber(frequencyPerDay!);

      if (frequencyPerDay == 1) {
        return 'Once daily';
      }

      if (frequencyPerDay == 2) {
        return 'Twice daily';
      }

      if (frequencyPerDay == 3) {
        return 'Three times daily';
      }

      if (frequencyPerDay == 4) {
        return 'Four times daily';
      }

      return '$count times daily';
    }

    return '';
  }

  String get displayRoute {
    final value = route?.trim();

    return value == null || value.isEmpty
        ? ''
        : value;
  }

  String get displayDirections {
    final parts = <String>[];

    if (displayDose.isNotEmpty) {
      parts.add(displayDose);
    }

    if (displayRoute.isNotEmpty) {
      parts.add(displayRoute);
    }

    if (displayFrequency.isNotEmpty) {
      parts.add(displayFrequency);
    }

    return parts.join(' • ');
  }

  bool get hasRefills =>
      (refillsAllowed ?? 0) > 0;

  bool get hasDuration =>
      durationDays != null &&
      durationDays! > 0;

  bool get hasInstructions =>
      instructions != null &&
      instructions!.trim().isNotEmpty;

  bool get hasReason =>
      reason != null &&
      reason!.trim().isNotEmpty;

  bool get isDiscontinued =>
      medication.discontinuedAt != null ||
      _isTerminalStatus(
        medication.status,
      );

  bool get isCurrent =>
      !isDiscontinued &&
      !_hasExpiredEndDate(
        medication.endAt,
      );

  bool get isPrevious =>
      !isCurrent;

  String get statusLabel {
    final value = status?.trim();

    if (value == null || value.isEmpty) {
      return isCurrent
          ? 'Current'
          : 'Previous';
    }

    switch (value.toLowerCase()) {
      case 'active':
        return 'Active';

      case 'approved':
        return 'Approved';

      case 'confirmed':
        return 'Confirmed';

      case 'ordered':
      case 'order':
        return 'Ordered';

      case 'in-progress':
      case 'in_progress':
        return 'In progress';

      case 'ongoing':
        return 'Ongoing';

      case 'completed':
        return 'Completed';

      case 'discontinued':
        return 'Discontinued';

      case 'cancelled':
      case 'canceled':
        return 'Cancelled';

      case 'expired':
        return 'Expired';

      case 'on-hold':
      case 'on_hold':
        return 'On hold';

      default:
        return _capitalizeWords(value);
    }
  }

  String get titleWithStrength {
    final parts = <String>[
      name,
    ];

    if (displayStrength.isNotEmpty) {
      parts.add(displayStrength);
    }

    return parts.join(' ');
  }

  String get subtitle {
    final parts = <String>[];

    if (displayForm.isNotEmpty) {
      parts.add(displayForm);
    }

    if (displayRoute.isNotEmpty) {
      parts.add(displayRoute);
    }

    return parts.join(' • ');
  }

  factory MedicationViewModel.fromHealthMedication(
    HealthMedication value,
  ) {
    return MedicationViewModel(
      medication: value,
    );
  }
}

/// ============================================================
/// HEALTH MEDICATION VIEW-MODEL EXTENSION
/// ============================================================
///
/// Keeps the convenient:
///
///     medication.viewModel
///
/// API without redefining HealthMedication.
/// ============================================================

extension HealthMedicationMedicationView
    on HealthMedication {
  MedicationViewModel get viewModel =>
      MedicationViewModel(
        medication: this,
      );
}

/// ============================================================
/// MEDICATION DETAIL SECTION
/// ============================================================

@immutable
class MedicationDetailSection {
  final String title;
  final List<MedicationDetailItem> items;

  const MedicationDetailSection({
    required this.title,
    this.items =
        const <MedicationDetailItem>[],
  });

  bool get isEmpty =>
      items.isEmpty;
}

/// ============================================================
/// MEDICATION DETAIL ITEM
/// ============================================================

@immutable
class MedicationDetailItem {
  final String label;
  final String value;
  final String? secondaryValue;

  const MedicationDetailItem({
    required this.label,
    required this.value,
    this.secondaryValue,
  });

  bool get hasSecondaryValue =>
      secondaryValue != null &&
      secondaryValue!.trim().isNotEmpty;
}

/// ============================================================
/// SAFE HELPERS
/// ============================================================

Map<String, dynamic>? _map(
  dynamic value,
) {
  if (value is Map<String, dynamic>) {
    return value;
  }

  if (value is Map) {
    return Map<String, dynamic>.from(value);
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

  return result.isEmpty
      ? null
      : result;
}

bool _bool(
  dynamic value,
) {
  if (value is bool) {
    return value;
  }

  if (value is num) {
    return value != 0;
  }

  final normalized =
      value
          ?.toString()
          .trim()
          .toLowerCase();

  return normalized == 'true' ||
      normalized == '1' ||
      normalized == 'yes';
}

int? _int(
  dynamic value,
) {
  if (value == null) {
    return null;
  }

  if (value is int) {
    return value;
  }

  if (value is num) {
    return value.toInt();
  }

  return int.tryParse(
    value.toString().trim(),
  );
}

double? _double(
  dynamic value,
) {
  if (value == null) {
    return null;
  }

  if (value is double) {
    return value;
  }

  if (value is num) {
    return value.toDouble();
  }

  return double.tryParse(
    value.toString().trim(),
  );
}

DateTime? _date(
  dynamic value,
) {
  if (value == null) {
    return null;
  }

  if (value is DateTime) {
    return value;
  }

  final text =
      value.toString().trim();

  if (text.isEmpty) {
    return null;
  }

  return DateTime.tryParse(text);
}

String? _firstAvailable(
  List<String?> values,
) {
  for (final value in values) {
    if (value != null &&
        value.trim().isNotEmpty) {
      return value.trim();
    }
  }

  return null;
}

String _formatNumber(
  double value,
) {
  if (value == value.roundToDouble()) {
    return value
        .toInt()
        .toString();
  }

  return value
      .toString()
      .replaceFirst(
        RegExp(r'0+$'),
        '',
      )
      .replaceFirst(
        RegExp(r'\.$'),
        '',
      );
}

bool _isTerminalStatus(
  String? value,
) {
  if (value == null) {
    return false;
  }

  switch (
      value.trim().toLowerCase()) {
    case 'discontinued':
    case 'cancelled':
    case 'canceled':
    case 'stopped':
    case 'completed':
    case 'expired':
    case 'inactive':
    case 'entered-in-error':
    case 'entered_in_error':
    case 'void':
      return true;

    default:
      return false;
  }
}

bool _hasExpiredEndDate(
  DateTime? value,
) {
  if (value == null) {
    return false;
  }

  return value.isBefore(
    DateTime.now(),
  );
}

String _capitalizeWords(
  String value,
) {
  return value
      .split(
        RegExp(r'[\s_-]+'),
      )
      .where(
        (part) => part.isNotEmpty,
      )
      .map(
        (part) =>
            '${part[0].toUpperCase()}'
            '${part.substring(1).toLowerCase()}',
      )
      .join(' ');
}