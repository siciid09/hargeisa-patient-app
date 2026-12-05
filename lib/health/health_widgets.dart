import 'package:flutter/material.dart';

import 'health_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// HEALTH WIDGETS — PRODUCTION UI
/// ============================================================
///
/// Presentation-only widgets for the real /patients/me/health
/// payload. No clinical/demo records are generated here.
///
/// If a field is absent from the backend, the UI says so instead
/// of inventing a value.
/// ============================================================

const _green = Color(0xFF009E49);
const _darkGreen = Color(0xFF007A38);
const _background = Color(0xFFF7FAF8);
const _text = Color(0xFF17212A);
const _muted = Color(0xFF687780);
const _border = Color(0xFFE7EEEA);

class HealthAppBar extends StatelessWidget {
  final Future<void> Function()? onRefresh;

  const HealthAppBar({
    super.key,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: _background,
      surfaceTintColor: _background,
      toolbarHeight: 68,
      titleSpacing: 18,
      title: const Row(
        children: [
          _BrandMark(),
          SizedBox(width: 11),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Health',
                style: TextStyle(
                  color: _text,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.35,
                ),
              ),
              SizedBox(height: 1),
              Text(
                'Your health information',
                style: TextStyle(
                  color: _muted,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        if (onRefresh != null)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: () => onRefresh!(),
                borderRadius: BorderRadius.circular(14),
                child: const SizedBox(
                  width: 43,
                  height: 43,
                  child: Icon(
                    Icons.refresh_rounded,
                    color: _darkGreen,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class HealthContent extends StatelessWidget {
  final HealthOverview data;
  final HealthAppointment? upcomingAppointment;
  final bool refreshing;
  final Future<void> Function() onRefresh;
final VoidCallback? onOpenMedications;
final VoidCallback? onOpenLaboratory;

  const HealthContent({
    super.key,
    required this.data,
    required this.upcomingAppointment,
    required this.refreshing,
    required this.onRefresh,
this.onOpenMedications,
this.onOpenLaboratory,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PatientHero(
          patient: data.patient,
          patientId: data.patientId,
        ),
        const SizedBox(height: 16),
        if (upcomingAppointment != null) ...[
          _UpcomingAppointmentCard(
            appointment: upcomingAppointment!,
          ),
          const SizedBox(height: 18),
        ],
        _OverviewSection(data: data),
        const SizedBox(height: 22),
        _Section(
          icon: Icons.warning_amber_rounded,
          title: 'Allergies',
          count: data.allergies.length,
          child: data.allergies.isEmpty
              ? const _NoRecords(
                  message:
                      'No allergies are recorded in your health record.',
                  icon: Icons.verified_user_outlined,
                )
              : Column(
                  children: data.allergies
                      .map(
                        (item) => _AllergyTile(item: item),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 18),
        _Section(
          icon: Icons.medical_information_outlined,
          title: 'Conditions',
          count: data.conditions.length,
          child: data.conditions.isEmpty
              ? const _NoRecords(
                  message:
                      'No medical conditions are recorded.',
                  icon: Icons.health_and_safety_outlined,
                )
              : Column(
                  children: data.conditions
                      .map(
                        (item) => _ConditionTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 18),
             _Section(
          icon: Icons.medication_outlined,
          title: 'Medications',
          count: data.medications.length,
          onTap: onOpenMedications,
          child: data.medications.isEmpty
              ? const _NoRecords(
                  message:
                      'No patient medications are currently recorded.',
                  icon: Icons.medication_liquid_outlined,
                )
              : Column(
                  children: data.medications
                      .map(
                        (item) => _MedicationTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ), const SizedBox(height: 18),
         _Section(
          icon: Icons.science_outlined,
          title: 'Laboratory Results',
          count: data.labResults.length,
          onTap: onOpenLaboratory,
          child: data.labResults.isEmpty
              ? const _NoRecords(
                  message:
                      'No laboratory results are recorded.',
                  icon: Icons.science_outlined,
                )
              : Column(
                  children: data.labResults
                      .map(
                        (item) => _LabResultTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),  const SizedBox(height: 18),
        _Section(
          icon: Icons.monitor_heart_outlined,
          title: 'Observations',
          count: data.observations.length,
          child: data.observations.isEmpty
              ? const _NoRecords(
                  message:
                      'No clinical observations are recorded.',
                  icon: Icons.monitor_heart_outlined,
                )
              : Column(
                  children: data.observations
                      .map(
                        (item) => _ObservationTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 18),
        _Section(
          icon: Icons.event_note_outlined,
          title: 'Appointments',
          count: data.appointments.length,
          child: data.appointments.isEmpty
              ? const _NoRecords(
                  message:
                      'No appointments are recorded for your account.',
                  icon: Icons.event_busy_outlined,
                )
              : Column(
                  children: data.appointments
                      .map(
                        (item) => _AppointmentTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 18),
        _Section(
          icon: Icons.local_hospital_outlined,
          title: 'Encounters',
          count: data.encounters.length,
          child: data.encounters.isEmpty
              ? const _NoRecords(
                  message:
                      'No clinical encounters are recorded.',
                  icon: Icons.local_hospital_outlined,
                )
              : Column(
                  children: data.encounters
                      .map(
                        (item) => _EncounterTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 18),
        _Section(
          icon: Icons.bed_outlined,
          title: 'Admissions',
          count: data.admissions.length,
          child: data.admissions.isEmpty
              ? const _NoRecords(
                  message:
                      'No hospital admissions are recorded.',
                  icon: Icons.bed_outlined,
                )
              : Column(
                  children: data.admissions
                      .map(
                        (item) => _AdmissionTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 18),
        _Section(
          icon: Icons.description_outlined,
          title: 'Clinical Notes',
          count: data.clinicalNotes.length,
          child: data.clinicalNotes.isEmpty
              ? const _NoRecords(
                  message:
                      'No clinical notes are available.',
                  icon: Icons.description_outlined,
                )
              : Column(
                  children: data.clinicalNotes
                      .map(
                        (item) => _ClinicalNoteTile(
                          item: item,
                        ),
                      )
                      .toList(),
                ),
        ),
        const SizedBox(height: 24),
        if (refreshing)
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Center(
              child: SizedBox(
                width: 19,
                height: 19,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: _green,
                ),
              ),
            ),
          ),
        const _DataIntegrityFooter(),
      ],
    );
  }
}

class _PatientHero extends StatelessWidget {
  final HealthPatient? patient;
  final String patientId;

  const _PatientHero({
    required this.patient,
    required this.patientId,
  });

  @override
  Widget build(BuildContext context) {
    final name = patient?.displayName.trim();
    final displayName =
        name == null || name.isEmpty ? 'Patient' : name;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _darkGreen,
            _green,
          ],
        ),
        borderRadius: BorderRadius.circular(27),
        boxShadow: [
          BoxShadow(
            color: _green.withValues(alpha: 0.16),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.20),
                  ),
                ),
                child: const Icon(
                  Icons.person_outline_rounded,
                  color: Colors.white,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'HEALTH RECORD',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 7.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        height: 1.1,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (_has(patient?.medicalRecordNumber))
                _HeroPill(
                  icon: Icons.badge_outlined,
                  text: patient!.medicalRecordNumber!,
                ),
              if (_has(patient?.bloodGroup))
                _HeroPill(
                  icon: Icons.bloodtype_outlined,
                  text: _joinNullable(
                    patient!.bloodGroup,
                    patient!.rhesusFactor,
                  ),
                ),
              if (_has(patient?.status))
                _HeroPill(
                  icon: Icons.verified_outlined,
                  text: _humanize(patient!.status!),
                ),
            ],
          ),
          if (patientId.trim().isNotEmpty) ...[
            const SizedBox(height: 11),
            Text(
              'Patient ID • ${_shortId(patientId)}',
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 7.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OverviewSection extends StatelessWidget {
  final HealthOverview data;

  const _OverviewSection({required this.data});

  @override
  Widget build(BuildContext context) {
    final items = [
      _OverviewMetric(
        icon: Icons.warning_amber_rounded,
        label: 'Allergies',
        value: data.allergies.length,
      ),
      _OverviewMetric(
        icon: Icons.medical_information_outlined,
        label: 'Conditions',
        value: data.conditions.length,
      ),
      _OverviewMetric(
        icon: Icons.medication_outlined,
        label: 'Medications',
        value: data.medications.length,
      ),
      _OverviewMetric(
        icon: Icons.science_outlined,
        label: 'Lab results',
        value: data.labResults.length,
      ),
      _OverviewMetric(
        icon: Icons.event_note_outlined,
        label: 'Appointments',
        value: data.appointments.length,
      ),
      _OverviewMetric(
        icon: Icons.local_hospital_outlined,
        label: 'Encounters',
        value: data.encounters.length,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeading(
          icon: Icons.dashboard_outlined,
          title: 'Health overview',
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.55,
          ),
          itemBuilder: (_, index) => _OverviewCard(
            metric: items[index],
          ),
        ),
      ],
    );
  }
}

class _OverviewMetric {
  final IconData icon;
  final String label;
  final int value;

  const _OverviewMetric({
    required this.icon,
    required this.label,
    required this.value,
  });
}

class _OverviewCard extends StatelessWidget {
  final _OverviewMetric metric;

  const _OverviewCard({required this.metric});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 33,
            height: 33,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7EF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              metric.icon,
              color: _darkGreen,
              size: 17,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${metric.value}',
                style: const TextStyle(
                  color: _text,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  metric.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UpcomingAppointmentCard extends StatelessWidget {
  final HealthAppointment appointment;

  const _UpcomingAppointmentCard({
    required this.appointment,
  });

  @override
  Widget build(BuildContext context) {
    final date = appointment.scheduledAt;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFCDEBD9),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.event_available_rounded,
                color: _green,
                size: 18,
              ),
              SizedBox(width: 7),
              Text(
                'NEXT APPOINTMENT',
                style: TextStyle(
                  color: _darkGreen,
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.9,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _formatDate(date),
            style: const TextStyle(
              color: _text,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatTime(date),
            style: const TextStyle(
              color: _green,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 13),
          if (appointment.providerName.isNotEmpty)
            _InfoLine(
              icon: Icons.person_outline_rounded,
              text: appointment.providerName,
            ),
          _InfoLine(
            icon: Icons.business_outlined,
            text: appointment.displayDepartment,
          ),
          _InfoLine(
            icon: Icons.location_on_outlined,
            text: appointment.displayFacility,
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final int count;
  final Widget child;
  final VoidCallback? onTap;

  const _Section({
    required this.icon,
    required this.title,
    required this.count,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeading(
          icon: icon,
          title: title,
          count: count,
          onTap: onTap,
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}
class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;
  final int? count;
  final VoidCallback? onTap;

  const _SectionHeading({
    required this.icon,
    required this.title,
    this.count,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final heading = Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF7EF),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            icon,
            color: _darkGreen,
            size: 17,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: _text,
              fontSize: 14,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.15,
            ),
          ),
        ),
        if (count != null)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _border),
            ),
            child: Text(
              '$count',
              style: const TextStyle(
                color: _darkGreen,
                fontSize: 8,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        if (onTap != null) ...[
          const SizedBox(width: 5),
          const Icon(
            Icons.chevron_right_rounded,
            color: _muted,
            size: 19,
          ),
        ],
      ],
    );

    if (onTap == null) {
      return heading;
    }

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 2,
          ),
          child: heading,
        ),
      ),
    );
  }
}
class _AllergyTile extends StatelessWidget {
  final HealthAllergy item;

  const _AllergyTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.warning_amber_rounded,
      iconBackground: const Color(0xFFFFF4DE),
      iconColor: const Color(0xFFB56B00),
      title: item.title,
      subtitle: _joinNonEmpty([
        item.reaction,
        item.severity == null
            ? null
            : _humanize(item.severity!),
      ]),
      date: item.recordedAt,
      status: item.status,
    );
  }
}

class _ConditionTile extends StatelessWidget {
  final HealthCondition item;

  const _ConditionTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.medical_information_outlined,
      title: item.title,
      subtitle: _joinNonEmpty([
        item.clinicalStatus == null
            ? null
            : _humanize(item.clinicalStatus!),
        item.verificationStatus == null
            ? null
            : _humanize(item.verificationStatus!),
      ]),
      date: item.recordedAt ?? item.onsetAt,
      status: item.clinicalStatus,
    );
  }
}

class _MedicationTile extends StatelessWidget {
  final HealthMedication item;

  const _MedicationTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final details = _joinNonEmpty([
      item.strength,
      item.dosageForm,
      item.route,
      item.frequencyText,
      item.doseDisplay,
    ]);

    return _RecordCard(
      icon: Icons.medication_outlined,
      title: item.title,
      subtitle: details,
      date: item.authoredAt,
      status: item.status,
      trailing: item.asNeeded
          ? const _MiniTag(
              text: 'AS NEEDED',
              color: _darkGreen,
            )
          : null,
    );
  }
}

class _LabResultTile extends StatelessWidget {
  final HealthLabResult item;

  const _LabResultTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.science_outlined,
      iconBackground: item.criticalResult
          ? const Color(0xFFFFECEC)
          : const Color(0xFFEAF7EF),
      iconColor: item.criticalResult
          ? const Color(0xFFD71920)
          : _darkGreen,
      title: item.title,
      subtitle: _joinNonEmpty([
        item.valueDisplay,
        item.referenceRange,
        item.conclusion,
      ]),
      date: item.resultedAt,
      status: item.resultStatus,
      trailing: item.criticalResult
          ? const _MiniTag(
              text: 'CRITICAL',
              color: Color(0xFFD71920),
            )
          : null,
    );
  }
}

class _ObservationTile extends StatelessWidget {
  final HealthObservation item;

  const _ObservationTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.monitor_heart_outlined,
      title: item.title,
      subtitle: _joinNonEmpty([
        item.displayValue,
        item.interpretation,
        item.notes,
      ]),
      date: item.observedAt,
      status: item.status,
    );
  }
}

class _AppointmentTile extends StatelessWidget {
  final HealthAppointment item;

  const _AppointmentTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final title = item.departmentName?.trim().isNotEmpty == true
        ? item.departmentName!
        : 'Appointment';

    return _RecordCard(
      icon: Icons.event_note_outlined,
      title: title,
      subtitle: _joinNonEmpty([
        item.providerName.isEmpty
            ? null
            : item.providerName,
        item.facilityName,
        item.appointmentType == null
            ? null
            : _humanize(item.appointmentType!),
      ]),
      date: item.scheduledAt,
      status: item.status,
    );
  }
}

class _EncounterTile extends StatelessWidget {
  final HealthEncounter item;

  const _EncounterTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.local_hospital_outlined,
      title: item.title,
      subtitle: _joinNonEmpty([
        item.encounterNumber,
        item.reasonForVisit,
        item.priority == null
            ? null
            : _humanize(item.priority!),
      ]),
      date: item.startedAt,
      status: item.status,
    );
  }
}

class _AdmissionTile extends StatelessWidget {
  final HealthAdmission item;

  const _AdmissionTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.bed_outlined,
      title: item.admissionNumber?.trim().isNotEmpty == true
          ? item.admissionNumber!
          : 'Hospital admission',
      subtitle: _joinNonEmpty([
        item.admissionType == null
            ? null
            : _humanize(item.admissionType!),
        item.admissionSource == null
            ? null
            : _humanize(item.admissionSource!),
        item.admissionReason,
      ]),
      date: item.admittedAt,
      status: item.status,
      trailing: item.isActive
          ? const _MiniTag(
              text: 'ACTIVE',
              color: _darkGreen,
            )
          : null,
    );
  }
}

class _ClinicalNoteTile extends StatelessWidget {
  final HealthClinicalNote item;

  const _ClinicalNoteTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return _RecordCard(
      icon: Icons.description_outlined,
      title: item.displayTitle,
      subtitle: item.confidential
          ? 'Confidential clinical note'
          : _truncate(
              item.body,
              fallback: 'Clinical note available.',
            ),
      date: item.signedAt ?? item.createdAt,
      status: item.status,
    );
  }
}

class _RecordCard extends StatelessWidget {
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final DateTime? date;
  final String? status;
  final Widget? trailing;

  const _RecordCard({
    required this.icon,
    required this.title,
    this.iconBackground = const Color(0xFFEAF7EF),
    this.iconColor = _darkGreen,
    this.subtitle,
    this.date,
    this.status,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: _border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 19,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _text,
                          fontSize: 11,
                          height: 1.25,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    if (trailing != null) ...[
                      const SizedBox(width: 6),
                      trailing!,
                    ],
                  ],
                ),
                if (_has(subtitle)) ...[
                  const SizedBox(height: 5),
                  Text(
                    subtitle!,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _muted,
                      fontSize: 8.5,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (date != null || _has(status)) ...[
                  const SizedBox(height: 7),
                  Wrap(
                    spacing: 7,
                    runSpacing: 5,
                    children: [
                      if (date != null)
                        _Meta(
                          icon: Icons.schedule_rounded,
                          text: _formatDateTime(date),
                        ),
                      if (_has(status))
                        _Meta(
                          icon: Icons.circle,
                          text: _humanize(status!),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoRecords extends StatelessWidget {
  final String message;
  final IconData icon;

  const _NoRecords({
    required this.message,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        16,
        19,
        16,
        19,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: const Color(0xFF9BA8AE),
            size: 25,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _muted,
              fontSize: 9,
              height: 1.4,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class HealthLoading extends StatelessWidget {
  const HealthLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _Skeleton(
          height: 190,
          radius: 27,
        ),
        const SizedBox(height: 16),
        Row(
          children: const [
            Expanded(
              child: _Skeleton(
                height: 106,
                radius: 19,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _Skeleton(
                height: 106,
                radius: 19,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        ...List.generate(
          5,
          (index) => const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: _Skeleton(
              height: 86,
              radius: 17,
            ),
          ),
        ),
      ],
    );
  }
}

class HealthErrorState extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;

  const HealthErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFFFD9D9),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEEEE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.cloud_off_rounded,
              color: Color(0xFFD71920),
              size: 29,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Unable to load health information',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _text,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _muted,
              fontSize: 9.5,
              height: 1.45,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 17),
          SizedBox(
            height: 46,
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(
                Icons.refresh_rounded,
                size: 18,
              ),
              label: const Text(
                'Try Again',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: _green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HealthEmptyState extends StatelessWidget {
  final String title;
  final String message;

  const HealthEmptyState({
    super.key,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 35),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7EF),
              borderRadius: BorderRadius.circular(21),
            ),
            child: const Icon(
              Icons.health_and_safety_outlined,
              color: _darkGreen,
              size: 31,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _text,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _muted,
              fontSize: 9.5,
              height: 1.45,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DataIntegrityFooter extends StatelessWidget {
  const _DataIntegrityFooter();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(
        top: 2,
        bottom: 3,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: Color(0xFF829098),
            size: 13,
          ),
          SizedBox(width: 5),
          Text(
            'Information shown from your hospital record',
            style: TextStyle(
              color: Color(0xFF829098),
              fontSize: 7.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 43,
      height: 43,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
      ),
      child: Image.asset(
        'asset/logo/image.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) {
          return const Icon(
            Icons.local_hospital_rounded,
            color: _green,
            size: 24,
          );
        },
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HeroPill({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Colors.white70,
            size: 12,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 7.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoLine({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(
            icon,
            color: _muted,
            size: 14,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _muted,
                fontSize: 8.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Meta({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 10,
          color: const Color(0xFF8A979D),
        ),
        const SizedBox(width: 3),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF8A979D),
            fontSize: 7.2,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _MiniTag extends StatelessWidget {
  final String text;
  final Color color;

  const _MiniTag({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 6.5,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  final double height;
  final double radius;

  const _Skeleton({
    required this.height,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: _border),
      ),
      child: const Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SizedBox(
            width: 80,
            height: 8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFEFF3F1),
                borderRadius: BorderRadius.all(
                  Radius.circular(8),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthFeatureIcon extends StatelessWidget {
  final IconData icon;

  const _AuthFeatureIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7EF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: _darkGreen,
        size: 21,
      ),
    );
  }
}

/// ============================================================
/// FORMAT HELPERS
/// ============================================================

bool _has(String? value) =>
    value != null && value.trim().isNotEmpty;

String _joinNonEmpty(Iterable<String?> values) {
  return values
      .where((value) => _has(value))
      .map((value) => value!.trim())
      .join(' • ');
}

String _joinNullable(String? first, String? second) {
  return _joinNonEmpty([first, second]);
}

String _truncate(
  String? value, {
  required String fallback,
}) {
  if (!_has(value)) return fallback;

  final text = value!.trim();
  if (text.length <= 150) return text;

  return '${text.substring(0, 147)}...';
}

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

String _shortId(String value) {
  if (value.length <= 18) return value;
  return '${value.substring(0, 8)}…${value.substring(value.length - 6)}';
}

String _formatDate(DateTime? value) {
  if (value == null) return 'Date not recorded';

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

  return '${months[value.month - 1]} ${value.day}, ${value.year}';
}

String _formatTime(DateTime? value) {
  if (value == null) return 'Time not recorded';

  final hour12 =
      value.hour == 0 ? 12 : value.hour > 12 ? value.hour - 12 : value.hour;
  final minute = value.minute.toString().padLeft(2, '0');
  final period = value.hour >= 12 ? 'PM' : 'AM';

  return '$hour12:$minute $period';
}

String _formatDateTime(DateTime? value) {
  if (value == null) return 'Date not recorded';
  return '${_formatDate(value)} • ${_formatTime(value)}';
}
