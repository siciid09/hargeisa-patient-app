import 'package:flutter/material.dart';

import 'health_models.dart';

class HealthAppBar extends StatelessWidget {
  final VoidCallback? onRefresh;

  const HealthAppBar({super.key, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      titleSpacing: 18,
      title: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(
              'asset/logo/image.png',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.local_hospital_rounded,
                color: Color(0xFF009E49),
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'My Health',
            style: TextStyle(
              color: Color(0xFF17212A),
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onRefresh,
              borderRadius: BorderRadius.circular(15),
              child: Ink(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF7EF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  onRefresh == null
                      ? Icons.sync_rounded
                      : Icons.refresh_rounded,
                  color: const Color(0xFF007A38),
                  size: 21,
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

  const HealthContent({
    super.key,
    required this.data,
    required this.upcomingAppointment,
    required this.refreshing,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final patient = data.patient;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _hero(patient, data.summary),
        const SizedBox(height: 18),
        if (refreshing) const LinearProgressIndicator(minHeight: 2),
        if (refreshing) const SizedBox(height: 10),

        const Text(
          'Health Overview',
          style: TextStyle(
            color: Color(0xFF17212A),
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 11),
        _stats(data.summary),

        const SizedBox(height: 24),
        _section(
          'Upcoming Appointment',
          upcomingAppointment == null
              ? const HealthEmptyState(
                  title: 'No upcoming appointment',
                  message: 'There are no eligible future booked appointments.',
                )
              : _appointmentCard(upcomingAppointment!),
        ),

        const SizedBox(height: 24),
        _section(
          'Allergies',
          _allergies(data.allergies),
        ),

        const SizedBox(height: 24),
        _section(
          'Medical Conditions',
          _conditions(data.conditions),
        ),

        const SizedBox(height: 24),
        _section(
          'Vital Signs & Observations',
          _observations(data.observations),
        ),

        const SizedBox(height: 24),
        _section(
          'Medications',
          _medications(data.medications),
        ),

        const SizedBox(height: 24),
        _section(
          'Laboratory Results',
          _labs(data.labResults),
        ),

        const SizedBox(height: 24),
        _section(
          'Medical Visits',
          _encounters(data.encounters),
        ),

        const SizedBox(height: 24),
        _section(
          'Admissions',
          _admissions(data.admissions),
        ),

        const SizedBox(height: 24),
        _section(
          'Clinical Notes',
          _notes(data.clinicalNotes),
        ),
      ],
    );
  }

  Widget _hero(PatientHealthPatient? patient, HealthSummary summary) {
    final name = patient?.displayName ?? 'Patient';
    final mrn = patient?.medicalRecordNumber;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF007A38),
            Color(0xFF009E49),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF009E49).withValues(alpha: .18),
            blurRadius: 24,
            offset: const Offset(0, 11),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 57,
                height: 57,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=500&q=90',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.person_rounded,
                      color: Color(0xFF009E49),
                      size: 30,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'My health record',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (mrn != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        'MRN • $mrn',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _status(patient?.status),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Your health, organized.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Your medical information is shown from your hospital record.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10.5,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              _heroStat('${summary.encounterCount}', 'Visits', Icons.medical_services_outlined),
              _heroStat(
                '${summary.allergyCount + summary.conditionCount + summary.observationCount}',
                'Health records',
                Icons.description_outlined,
              ),
              _heroStat('${summary.medicationCount}', 'Medications', Icons.medication_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _status(String? status) {
    final text = status == null || status.trim().isEmpty ? 'Unknown' : status;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .16),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_rounded, color: Colors.white, size: 14),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroStat(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 7),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 19),
            const SizedBox(width: 7),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stats(HealthSummary s) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _stat('Allergies', s.allergyCount, Icons.warning_amber_rounded, const Color(0xFFE5791A))),
            const SizedBox(width: 9),
            Expanded(child: _stat('Conditions', s.conditionCount, Icons.favorite_rounded, const Color(0xFFD71920))),
          ],
        ),
        const SizedBox(height: 9),
        Row(
          children: [
            Expanded(child: _stat('Medications', s.medicationCount, Icons.medication_rounded, const Color(0xFF7657D6))),
            const SizedBox(width: 9),
            Expanded(child: _stat('Lab Results', s.labResultCount, Icons.science_rounded, const Color(0xFF3F6ED8))),
          ],
        ),
        const SizedBox(height: 9),
        Row(
          children: [
            Expanded(child: _stat('Visits', s.encounterCount, Icons.medical_services_rounded, const Color(0xFF009E49))),
            const SizedBox(width: 9),
            Expanded(child: _stat('Admissions', s.admissionCount, Icons.local_hotel_rounded, const Color(0xFF007A38))),
          ],
        ),
      ],
    );
  }

  Widget _stat(String title, int value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Colors.black.withValues(alpha: .035)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .09),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 19),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$value',
                  style: TextStyle(
                    color: color,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF687780),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF17212A),
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 11),
        child,
      ],
    );
  }

  Widget _appointmentCard(HealthAppointment a) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconBox(Icons.calendar_month_rounded, const Color(0xFF009E49)),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  a.date.isEmpty ? 'Upcoming appointment' : a.date,
                  style: const TextStyle(
                    color: Color(0xFF17212A),
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              _pill(a.status.isEmpty ? 'Upcoming' : a.status, const Color(0xFF009E49)),
            ],
          ),
          const SizedBox(height: 13),
          if (a.time.isNotEmpty) _detail('Time', a.time),
          if (a.department.isNotEmpty) _detail('Department', a.department),
          if (a.provider.isNotEmpty) _detail('Provider', a.provider),
          if (a.facility.isNotEmpty) _detail('Facility', a.facility),
          if (a.type.isNotEmpty) _detail('Type', a.type),
        ],
      ),
    );
  }

  Widget _allergies(List<HealthAllergy> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No allergies recorded',
      message: 'No allergy records are currently available.',
    );
    return Column(children: items.map((a) => _card(
      child: _record(
        Icons.warning_amber_rounded,
        const Color(0xFFE5791A),
        a.title,
        [
          if (a.reaction.isNotEmpty) 'Reaction: ${a.reaction}',
          if (a.severity.isNotEmpty) 'Severity: ${a.severity}',
          if (a.status.isNotEmpty) 'Status: ${a.status}',
          if (a.date.isNotEmpty) a.date,
        ],
      ),
    )).toList());
  }

  Widget _conditions(List<HealthCondition> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No conditions recorded',
      message: 'No medical conditions are currently available.',
    );
    return Column(children: items.map((c) => _card(
      child: _record(
        Icons.favorite_rounded,
        const Color(0xFFD71920),
        c.title,
        [
          if (c.status.isNotEmpty) 'Status: ${c.status}',
          if (c.verification.isNotEmpty) 'Verification: ${c.verification}',
          if (c.date.isNotEmpty) c.date,
        ],
      ),
    )).toList());
  }

  Widget _observations(List<HealthObservation> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No observations recorded',
      message: 'Vital signs and other observations will appear here when recorded.',
    );
    return Column(children: items.map((o) => _card(
      child: _record(
        Icons.monitor_heart_rounded,
        const Color(0xFFD71920),
        o.title,
        [
          o.value,
          if (o.status.isNotEmpty) 'Status: ${o.status}',
          if (o.date.isNotEmpty) o.date,
        ],
      ),
    )).toList());
  }

  Widget _medications(List<HealthMedication> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No medications recorded',
      message: 'No patient prescriptions are currently available.',
    );
    return Column(children: items.map((m) => _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconBox(Icons.medication_rounded, const Color(0xFF7657D6)),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  m.name,
                  style: const TextStyle(
                    color: Color(0xFF17212A),
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              if (m.status.isNotEmpty) _pill(m.status, const Color(0xFF7657D6)),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 5,
            children: [
              if (m.strength.isNotEmpty) _smallInfo('Strength', m.strength),
              if (m.dose.isNotEmpty) _smallInfo('Dose', m.dose),
              if (m.route.isNotEmpty) _smallInfo('Route', m.route),
              if (m.frequency.isNotEmpty) _smallInfo('Frequency', m.frequency),
              if (m.duration.isNotEmpty) _smallInfo('Duration', m.duration),
            ],
          ),
          if (m.instructions.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              m.instructions,
              style: const TextStyle(
                color: Color(0xFF687780),
                fontSize: 9.5,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    )).toList());
  }

  Widget _labs(List<HealthLabResult> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No laboratory results',
      message: 'Laboratory results will appear here after they are recorded.',
    );
    return Column(children: items.map((l) => _card(
      child: _record(
        Icons.science_rounded,
        l.critical ? const Color(0xFFD71920) : const Color(0xFF3F6ED8),
        l.title,
        [
          if (l.value.isNotEmpty) 'Result: ${l.value}${l.unit.isEmpty ? '' : ' ${l.unit}'}',
          if (l.referenceRange.isNotEmpty) 'Reference: ${l.referenceRange}',
          if (l.status.isNotEmpty) 'Status: ${l.status}',
          if (l.date.isNotEmpty) l.date,
          if (l.critical) 'Critical result',
        ],
      ),
    )).toList());
  }

  Widget _encounters(List<HealthEncounter> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No visits recorded',
      message: 'Completed and recorded medical encounters will appear here.',
    );
    return Column(children: items.map((e) => _card(
      child: _record(
        Icons.medical_services_rounded,
        const Color(0xFF009E49),
        e.type,
        [
          if (e.department.isNotEmpty) 'Department: ${e.department}',
          if (e.staff.isNotEmpty) 'Provider: ${e.staff}',
          if (e.reason.isNotEmpty) 'Reason: ${e.reason}',
          if (e.status.isNotEmpty) 'Status: ${e.status}',
          if (e.date.isNotEmpty) e.date,
        ],
      ),
    )).toList());
  }

  Widget _admissions(List<HealthAdmission> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No admissions recorded',
      message: 'Hospital admissions will appear here when available.',
    );
    return Column(children: items.map((a) => _card(
      child: _record(
        Icons.local_hotel_rounded,
        const Color(0xFF007A38),
        a.number,
        [
          if (a.type.isNotEmpty) 'Type: ${a.type}',
          if (a.reason.isNotEmpty) 'Reason: ${a.reason}',
          if (a.status.isNotEmpty) 'Status: ${a.status}',
          if (a.admittedAt.isNotEmpty) 'Admitted: ${a.admittedAt}',
          if (a.dischargedAt.isNotEmpty) 'Discharged: ${a.dischargedAt}',
          if (a.disposition.isNotEmpty) 'Disposition: ${a.disposition}',
        ],
      ),
    )).toList());
  }

  Widget _notes(List<HealthClinicalNote> items) {
    if (items.isEmpty) return const HealthEmptyState(
      title: 'No clinical notes',
      message: 'Non-confidential clinical notes will appear here when available.',
    );
    return Column(children: items.map((n) => _card(
      child: _record(
        Icons.description_rounded,
        const Color(0xFF009E49),
        n.title,
        [
          if (n.type.isNotEmpty) 'Type: ${n.type}',
          if (n.status.isNotEmpty) 'Status: ${n.status}',
          if (n.date.isNotEmpty) n.date,
        ],
        body: n.body,
      ),
    )).toList());
  }

  Widget _record(
    IconData icon,
    Color color,
    String title,
    List<String> lines, {
    String? body,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _iconBox(icon, color),
            const SizedBox(width: 11),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF17212A),
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        if (lines.isNotEmpty) ...[
          const SizedBox(height: 10),
          ...lines.map((line) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              line,
              style: const TextStyle(
                color: Color(0xFF687780),
                fontSize: 9,
              ),
            ),
          )),
        ],
        if (body != null && body.trim().isNotEmpty) ...[
          const SizedBox(height: 7),
          Text(
            body,
            maxLines: 8,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF17212A),
              fontSize: 9.5,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF687780),
                fontSize: 9,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF17212A),
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF687780),
            fontSize: 7.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF17212A),
            fontSize: 9,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _iconBox(IconData icon, Color color) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: color.withValues(alpha: .09),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  Widget _pill(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .09),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 8,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withValues(alpha: .035)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .025),
            blurRadius: 17,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withValues(alpha: .035)),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.folder_open_rounded,
            color: Color(0xFF8A969C),
            size: 30,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF17212A),
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF687780),
              fontSize: 8.5,
              height: 1.35,
            ),
          ),
        ],
      ),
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
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 70),
        child: Column(
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: Color(0xFFD71920),
              size: 40,
            ),
            const SizedBox(height: 12),
            const Text(
              'Could not load health information',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF17212A),
                fontSize: 14,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF687780),
                fontSize: 9,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 17),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF009E49),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HealthLoading extends StatelessWidget {
  const HealthLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        7,
        (index) => Container(
          width: double.infinity,
          height: index == 0 ? 230 : 90,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
      ),
    );
  }
}
