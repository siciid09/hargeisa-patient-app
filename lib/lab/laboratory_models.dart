import 'package:flutter/foundation.dart';

import '../health/health_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LABORATORY MODELS — PRODUCTION
/// ============================================================
///
/// This file contains presentation/domain helpers for the
/// patient-facing Laboratory feature.
///
/// IMPORTANT:
/// - HealthLabResult is NOT redefined here.
/// - The canonical HealthLabResult remains in health_models.dart.
/// - No fake laboratory records are created.
/// - No sample/demo values are created.
/// - Missing backend values remain missing.
///
/// Backend source:
///
///     GET /patients/me/health
///
/// The health endpoint provides:
///
///     labResults
///
/// Canonical model:
///
///     HealthLabResult
/// ============================================================

/// ============================================================
/// LABORATORY RESULT VIEW MODEL
/// ============================================================
///
/// A presentation-safe wrapper around the canonical
/// HealthLabResult.
///
/// This keeps UI formatting out of the database model while
/// preserving every real backend value.
@immutable
class LaboratoryResultViewModel {
  final HealthLabResult result;

  const LaboratoryResultViewModel({
    required this.result,
  });

  // ============================================================
  // IDENTITY
  // ============================================================

  String get id =>
      result.id;

  String? get labOrderId =>
      result.labOrderId;

  String? get specimenId =>
      result.specimenId;

  String? get patientId =>
      result.patientId;

  String? get encounterId =>
      result.encounterId;

  // ============================================================
  // TEST
  // ============================================================

  String get title {
    final name =
        result.testName?.trim();

    if (name != null &&
        name.isNotEmpty) {
      return name;
    }

    final code =
        result.testCode?.trim();

    if (code != null &&
        code.isNotEmpty) {
      return code;
    }

    return 'Laboratory result';
  }

  String get testCode =>
      result.testCode?.trim() ?? '';

  // ============================================================
  // RESULT
  // ============================================================

  String get resultText =>
      result.resultText?.trim() ?? '';

  double? get numericValue =>
      result.numericValue;

  String get unit =>
      result.unit?.trim() ?? '';

  String get referenceRange =>
      result.referenceRange?.trim() ?? '';

  String get conclusion =>
      result.conclusion?.trim() ?? '';

  String get interpretation =>
      result.interpretation?.trim() ?? '';

  bool get isCritical =>
      result.criticalResult;

  // ============================================================
  // STATUS
  // ============================================================

  String get status =>
      result.resultStatus?.trim() ?? '';

  String get normalizedStatus =>
      status
          .toLowerCase()
          .replaceAll(
            RegExp(r'[\s\-]+'),
            '_',
          );

  bool get isFinal =>
      const {
        'final',
        'completed',
        'complete',
        'verified',
        'released',
        'available',
        'resulted',
      }.contains(
        normalizedStatus,
      );

  bool get isPending {
    if (isFinal) {
      return false;
    }

    return const {
      'pending',
      'ordered',
      'order',
      'preliminary',
      'processing',
      'in_progress',
      'received',
      'collected',
      'scheduled',
    }.contains(
      normalizedStatus,
    );
  }

  bool get hasResultValue =>
      resultText.isNotEmpty ||
      numericValue != null;

  bool get hasReferenceRange =>
      referenceRange.isNotEmpty;

  bool get hasConclusion =>
      conclusion.isNotEmpty;

  bool get hasInterpretation =>
      interpretation.isNotEmpty;

  // ============================================================
  // DISPLAY VALUE
  // ============================================================

  String get valueDisplay {
    if (resultText.isNotEmpty) {
      return resultText;
    }

    if (numericValue != null) {
      final numeric =
          _formatNumber(
        numericValue!,
      );

      if (unit.isNotEmpty) {
        return '$numeric $unit';
      }

      return numeric;
    }

    return 'Result recorded';
  }

  // ============================================================
  // DATES
  // ============================================================

  DateTime? get resultedAt =>
      result.resultedAt;

  DateTime? get verifiedAt =>
      result.verifiedAt;

  DateTime? get createdAt =>
      result.createdAt;

  DateTime? get updatedAt =>
      result.updatedAt;

  String get resultDateDisplay =>
      formatLaboratoryDate(
        resultedAt,
      );

  String get verifiedDateDisplay =>
      formatLaboratoryDate(
        verifiedAt,
      );

  // ============================================================
  // STAFF REFERENCES
  // ============================================================

  String? get performedByStaffId =>
      result.performedByStaffId;

  String? get verifiedByStaffId =>
      result.verifiedByStaffId;

  // ============================================================
  // METADATA
  // ============================================================

  Map<String, dynamic> get metadata =>
      Map<String, dynamic>.unmodifiable(
        result.metadata,
      );

  // ============================================================
  // RAW COMPATIBILITY MAP
  // ============================================================
  ///
  /// This is intentionally reconstructed from the canonical
  /// typed model.
  ///
  /// It exists for presentation components that need to inspect
  /// optional backend fields without creating a second model.
  Map<String, dynamic> get raw =>
      <String, dynamic>{
        'id': result.id,
        'lab_order_id': result.labOrderId,
        'specimen_id': result.specimenId,
        'patient_id': result.patientId,
        'encounter_id': result.encounterId,
        'result_status': result.resultStatus,
        'test_code': result.testCode,
        'test_name': result.testName,
        'result_text': result.resultText,
        'numeric_value': result.numericValue,
        'unit': result.unit,
        'reference_range':
            result.referenceRange,
        'conclusion':
            result.conclusion,
        'interpretation':
            result.interpretation,
        'critical_result':
            result.criticalResult,
        'resulted_at':
            result.resultedAt
                ?.toIso8601String(),
        'verified_at':
            result.verifiedAt
                ?.toIso8601String(),
        'performed_by_staff_id':
            result.performedByStaffId,
        'verified_by_staff_id':
            result.verifiedByStaffId,
        'metadata':
            result.metadata,
        'created_at':
            result.createdAt
                ?.toIso8601String(),
        'updated_at':
            result.updatedAt
                ?.toIso8601String(),
      };

  // ============================================================
  // CONVERSION
  // ============================================================

  static LaboratoryResultViewModel fromHealthResult(
    HealthLabResult value,
  ) {
    return LaboratoryResultViewModel(
      result: value,
    );
  }

  static List<LaboratoryResultViewModel>
      fromHealthResults(
    Iterable<HealthLabResult> values,
  ) {
    return values
        .map(
          LaboratoryResultViewModel
              .fromHealthResult,
        )
        .toList(
          growable: false,
        );
  }
}

/// ============================================================
/// LABORATORY SUMMARY
/// ============================================================

@immutable
class LaboratorySummary {
  final int total;
  final int available;
  final int pending;
  final int critical;

  const LaboratorySummary({
    required this.total,
    required this.available,
    required this.pending,
    required this.critical,
  });

  factory LaboratorySummary.fromResults(
    Iterable<HealthLabResult> results,
  ) {
    var total = 0;
    var available = 0;
    var pending = 0;
    var critical = 0;

    for (final result in results) {
      total++;

      final view =
          LaboratoryResultViewModel(
        result: result,
      );

      if (view.isCritical) {
        critical++;
      }

      if (view.isFinal) {
        available++;
      }

      if (view.isPending) {
        pending++;
      }
    }

    return LaboratorySummary(
      total: total,
      available: available,
      pending: pending,
      critical: critical,
    );
  }

  const LaboratorySummary.empty()
      : total = 0,
        available = 0,
        pending = 0,
        critical = 0;

  bool get hasResults =>
      total > 0;

  bool get hasCritical =>
      critical > 0;
}

/// ============================================================
/// LABORATORY DETAIL ITEM
/// ============================================================

@immutable
class LaboratoryDetailItem {
  final String label;
  final String value;
  final bool emphasize;
  final bool critical;

  const LaboratoryDetailItem({
    required this.label,
    required this.value,
    this.emphasize = false,
    this.critical = false,
  });

  bool get hasValue =>
      value.trim().isNotEmpty;
}

/// ============================================================
/// LABORATORY DETAIL DATA
/// ============================================================

@immutable
class LaboratoryResultDetails {
  final LaboratoryResultViewModel result;
  final List<LaboratoryDetailItem> items;

  const LaboratoryResultDetails({
    required this.result,
    required this.items,
  });

  factory LaboratoryResultDetails.fromResult(
    HealthLabResult value,
  ) {
    final model =
        LaboratoryResultViewModel(
      result: value,
    );

    final items =
        <LaboratoryDetailItem>[];

    if (model.hasResultValue) {
      items.add(
        LaboratoryDetailItem(
          label: 'Result',
          value:
              model.valueDisplay,
          emphasize: true,
          critical:
              model.isCritical,
        ),
      );
    }

    if (model.hasReferenceRange) {
      items.add(
        LaboratoryDetailItem(
          label:
              'Reference range',
          value:
              model.referenceRange,
        ),
      );
    }

    if (model.hasInterpretation) {
      items.add(
        LaboratoryDetailItem(
          label:
              'Interpretation',
          value:
              model.interpretation,
        ),
      );
    }

    if (model.hasConclusion) {
      items.add(
        LaboratoryDetailItem(
          label: 'Conclusion',
          value:
              model.conclusion,
        ),
      );
    }

    if (model.resultDateDisplay
        .isNotEmpty) {
      items.add(
        LaboratoryDetailItem(
          label:
              'Result date',
          value:
              model.resultDateDisplay,
        ),
      );
    }

    if (model.verifiedDateDisplay
        .isNotEmpty) {
      items.add(
        LaboratoryDetailItem(
          label:
              'Verified',
          value:
              model.verifiedDateDisplay,
        ),
      );
    }

    return LaboratoryResultDetails(
      result: model,
      items:
          List<LaboratoryDetailItem>.unmodifiable(
        items,
      ),
    );
  }
}

/// ============================================================
/// EXTENSIONS
/// ============================================================
///
/// Compatibility helpers for the laboratory controller/page.
///
/// The canonical HealthLabResult already contains strongly typed
/// fields. These extensions provide convenient presentation names
/// without duplicating the model.

extension HealthLabResultLaboratoryExtension
    on HealthLabResult {
  /// Existing result status under a short UI-friendly name.
  String get status =>
      resultStatus?.trim() ?? '';

  /// Existing result text/numeric value under a UI-friendly name.
  String get value {
    final text =
        resultText?.trim();

    if (text != null &&
        text.isNotEmpty) {
      return text;
    }

    if (numericValue != null) {
      return _formatNumber(
        numericValue!,
      );
    }

    return '';
  }

  /// Existing critical flag under a short UI-friendly name.
  bool get critical =>
      criticalResult;

  /// Existing result date under a UI-friendly
  /// string representation.
  String get date =>
      formatLaboratoryDate(
        resultedAt,
      );

  /// Compatibility map assembled from typed fields.
  Map<String, dynamic> get raw =>
      <String, dynamic>{
        'id': id,
        'lab_order_id':
            labOrderId,
        'specimen_id':
            specimenId,
        'patient_id':
            patientId,
        'encounter_id':
            encounterId,
        'result_status':
            resultStatus,
        'test_code':
            testCode,
        'test_name':
            testName,
        'result_text':
            resultText,
        'numeric_value':
            numericValue,
        'unit': unit,
        'reference_range':
            referenceRange,
        'conclusion':
            conclusion,
        'interpretation':
            interpretation,
        'critical_result':
            criticalResult,
        'resulted_at':
            resultedAt
                ?.toIso8601String(),
        'verified_at':
            verifiedAt
                ?.toIso8601String(),
        'performed_by_staff_id':
            performedByStaffId,
        'verified_by_staff_id':
            verifiedByStaffId,
        'metadata':
            metadata,
        'created_at':
            createdAt
                ?.toIso8601String(),
        'updated_at':
            updatedAt
                ?.toIso8601String(),
      };
}

/// ============================================================
/// FORMATTING
/// ============================================================

String formatLaboratoryDate(
  DateTime? value,
) {
  if (value == null) {
    return '';
  }

  final date =
      value.toLocal();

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

  return '${months[date.month - 1]} '
      '${date.day}, '
      '${date.year}';
}

String formatLaboratoryDateTime(
  DateTime? value,
) {
  if (value == null) {
    return '';
  }

  final date =
      value.toLocal();

  final hour =
      date.hour % 12 == 0
          ? 12
          : date.hour % 12;

  final minute =
      date.minute
          .toString()
          .padLeft(
            2,
            '0',
          );

  final period =
      date.hour >= 12
          ? 'PM'
          : 'AM';

  return '${formatLaboratoryDate(value)} '
      '$hour:$minute $period';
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
        RegExp(r'\.?0+$'),
        '',
      );
}