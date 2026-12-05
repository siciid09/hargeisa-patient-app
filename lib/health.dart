import 'package:flutter/material.dart';

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  static const Color green = Color(0xFF009E49);
  static const Color darkGreen = Color(0xFF007A38);
  static const Color lightGreen = Color(0xFFEAF7EF);

  static const Color darkText = Color(0xFF17212A);
  static const Color secondaryText = Color(0xFF687780);
  static const Color background = Color(0xFFF7FAF8);

  static const Color red = Color(0xFFD71920);
  static const Color blue = Color(0xFF3F6ED8);
  static const Color purple = Color(0xFF7657D6);
  static const Color orange = Color(0xFFE5791A);

  int selectedTab = 0;

  final List<String> tabs = [
    'Overview',
    'Records',
    'Medications',
    'Results',
    'Visits',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                18,
                8,
                18,
                30,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _buildHealthHero(),
                  const SizedBox(height: 18),

                  _buildTabs(),
                  const SizedBox(height: 18),

                  AnimatedSwitcher(
                    duration:
                        const Duration(milliseconds: 250),
                    child: _buildSelectedTab(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // APP BAR
  // ============================================================

  Widget _buildAppBar() {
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
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(
              'asset/logo/image.png',
              fit: BoxFit.contain,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return const Icon(
                  Icons.local_hospital_rounded,
                  color: green,
                  size: 26,
                );
              },
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'My Health',
            style: TextStyle(
              color: darkText,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: _topButton(
            Icons.search_rounded,
            () {},
          ),
        ),
      ],
    );
  }

  Widget _topButton(
    IconData icon,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Ink(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: lightGreen,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            icon,
            color: darkGreen,
            size: 21,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEALTH HERO
  // ============================================================

  Widget _buildHealthHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            darkGreen,
            green,
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: green.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 11),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 57,
                height: 57,
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://images.unsplash.com/photo-1531123897727-8f129e1688ce'
                    '?auto=format&fit=crop&w=500&q=90',
                    fit: BoxFit.cover,
                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return Container(
                        color: lightGreen,
                        child: const Icon(
                          Icons.person_rounded,
                          color: green,
                          size: 30,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Mubarik Osman',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Patient No. HGH-2026-00125',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.verified_rounded,
                      color: Colors.white,
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Active',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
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
            'Securely access your medical information anytime.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10.5,
              height: 1.35,
            ),
          ),

          const SizedBox(height: 17),

          Row(
            children: [
              Expanded(
                child: _healthHeroStat(
                  '12',
                  'Visits',
                  Icons.medical_services_outlined,
                ),
              ),
              Expanded(
                child: _healthHeroStat(
                  '08',
                  'Records',
                  Icons.description_outlined,
                ),
              ),
              Expanded(
                child: _healthHeroStat(
                  '03',
                  'Medications',
                  Icons.medication_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _healthHeroStat(
    String value,
    String label,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(right: 7),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 19,
          ),
          const SizedBox(width: 7),
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TABS
  // ============================================================

  Widget _buildTabs() {
    return Container(
      height: 47,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4F1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          for (int i = 0; i < tabs.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTab = i;
                  });
                },
                child: AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selectedTab == i
                        ? Colors.white
                        : Colors.transparent,
                    borderRadius:
                        BorderRadius.circular(12),
                    boxShadow:
                        selectedTab == i
                            ? [
                                BoxShadow(
                                  color: Colors.black
                                      .withValues(
                                    alpha: 0.05,
                                  ),
                                  blurRadius: 7,
                                  offset:
                                      const Offset(
                                    0,
                                    2,
                                  ),
                                ),
                              ]
                            : null,
                  ),
                  child: Text(
                    tabs[i],
                    style: TextStyle(
                      color: selectedTab == i
                          ? darkGreen
                          : secondaryText,
                      fontSize: 9.5,
                      fontWeight: selectedTab == i
                          ? FontWeight.w900
                          : FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ============================================================
  // SELECTED TAB
  // ============================================================

  Widget _buildSelectedTab() {
    switch (selectedTab) {
      case 1:
        return _recordsTab();

      case 2:
        return _medicationsTab();

      case 3:
        return _resultsTab();

      case 4:
        return _visitsTab();

      default:
        return _overviewTab();
    }
  }

  // ============================================================
  // OVERVIEW
  // ============================================================

  Widget _overviewTab() {
    return Column(
      key: const ValueKey('overview'),
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          'Health Overview',
          'View All',
        ),

        const SizedBox(height: 11),

        Row(
          children: [
            Expanded(
              child: _statusCard(
                title: 'Allergies',
                value: '1',
                subtitle: 'Recorded',
                icon: Icons.warning_amber_rounded,
                color: orange,
                background: const Color(0xFFFFF4E8),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _statusCard(
                title: 'Conditions',
                value: '2',
                subtitle: 'Active',
                icon: Icons.favorite_rounded,
                color: red,
                background: const Color(0xFFFFEEEE),
              ),
            ),
          ],
        ),

        const SizedBox(height: 9),

        Row(
          children: [
            Expanded(
              child: _statusCard(
                title: 'Medications',
                value: '3',
                subtitle: 'Current',
                icon: Icons.medication_rounded,
                color: purple,
                background: const Color(0xFFF2EEFF),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _statusCard(
                title: 'Lab Results',
                value: '4',
                subtitle: 'Recent',
                icon: Icons.science_rounded,
                color: blue,
                background: const Color(0xFFEEF4FF),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        _sectionHeader(
          'Important Health Information',
          'View All',
        ),

        const SizedBox(height: 11),

        _allergyCard(),

        const SizedBox(height: 10),

        _conditionsCard(),

        const SizedBox(height: 24),

        _sectionHeader(
          'Current Medications',
          'See All',
        ),

        const SizedBox(height: 11),

        _medicationPreview(
          icon: Icons.medication_rounded,
          name: 'Paracetamol',
          dose: '500 mg',
          frequency: 'Twice daily',
          color: purple,
        ),

        const SizedBox(height: 8),

        _medicationPreview(
          icon: Icons.medication_rounded,
          name: 'Amoxicillin',
          dose: '500 mg',
          frequency: 'Three times daily',
          color: blue,
        ),

        const SizedBox(height: 24),

        _sectionHeader(
          'Latest Results',
          'See All',
        ),

        const SizedBox(height: 11),

        _resultPreview(
          icon: Icons.science_rounded,
          title: 'Complete Blood Count',
          department: 'Laboratory',
          date: '09 Sep 2026',
          status: 'Available',
          color: blue,
        ),

        const SizedBox(height: 8),

        _resultPreview(
          icon: Icons.image_rounded,
          title: 'Chest X-Ray',
          department: 'Radiology',
          date: '06 Sep 2026',
          status: 'Available',
          color: purple,
        ),

        const SizedBox(height: 24),

        _currentAdmission(),

        const SizedBox(height: 24),

        _quickHealthActions(),
      ],
    );
  }

  // ============================================================
  // RECORDS
  // ============================================================

  Widget _recordsTab() {
    return Column(
      key: const ValueKey('records'),
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          'Medical Records',
          'Filter',
        ),

        const SizedBox(height: 11),

        _filterRow([
          'All',
          'Diagnoses',
          'Notes',
          'Procedures',
        ]),

        const SizedBox(height: 13),

        _recordCard(
          title: 'General Medicine Visit',
          subtitle:
              'Routine consultation and assessment',
          doctor: 'Dr. Ahmed Mohamed',
          department: 'General Medicine',
          date: '09 Sep 2026',
          icon: Icons.medical_services_rounded,
          color: green,
        ),

        _recordCard(
          title: 'Blood Pressure Observation',
          subtitle:
              'Routine vital sign observation',
          doctor: 'Nurse Staff',
          department: 'Nursing',
          date: '08 Sep 2026',
          icon: Icons.monitor_heart_rounded,
          color: red,
        ),

        _recordCard(
          title: 'Clinical Procedure',
          subtitle:
              'Documented clinical procedure',
          doctor: 'Dr. Mohamed Hassan',
          department: 'General Medicine',
          date: '04 Sep 2026',
          icon: Icons.health_and_safety_rounded,
          color: purple,
        ),

        _recordCard(
          title: 'Previous Consultation',
          subtitle:
              'Follow-up medical assessment',
          doctor: 'Dr. Ahmed Mohamed',
          department: 'General Medicine',
          date: '20 Aug 2026',
          icon: Icons.description_rounded,
          color: blue,
        ),
      ],
    );
  }

  // ============================================================
  // MEDICATIONS
  // ============================================================

  Widget _medicationsTab() {
    return Column(
      key: const ValueKey('medications'),
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          'Medications',
          'History',
        ),

        const SizedBox(height: 12),

        _filterRow([
          'Active',
          'History',
        ]),

        const SizedBox(height: 14),

        _largeMedicationCard(
          name: 'Paracetamol',
          strength: '500 mg',
          instructions:
              'Take 500 mg by mouth twice daily.',
          frequency: 'Twice daily',
          duration: '5 days',
          prescribedBy: 'Dr. Ahmed Mohamed',
          status: 'Active',
          color: purple,
        ),

        _largeMedicationCard(
          name: 'Amoxicillin',
          strength: '500 mg',
          instructions:
              'Take 500 mg by mouth three times daily.',
          frequency: 'Three times daily',
          duration: '7 days',
          prescribedBy: 'Dr. Ahmed Mohamed',
          status: 'Active',
          color: blue,
        ),

        _largeMedicationCard(
          name: 'Ibuprofen',
          strength: '400 mg',
          instructions:
              'Take as directed by your doctor.',
          frequency: 'As prescribed',
          duration: '3 days',
          prescribedBy: 'Dr. Mohamed Hassan',
          status: 'Active',
          color: orange,
        ),
      ],
    );
  }

  // ============================================================
  // RESULTS
  // ============================================================

  Widget _resultsTab() {
    return Column(
      key: const ValueKey('results'),
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          'Lab & Imaging Results',
          'Filter',
        ),

        const SizedBox(height: 12),

        _filterRow([
          'All',
          'Laboratory',
          'Imaging',
        ]),

        const SizedBox(height: 14),

        _largeResultCard(
          type: 'Laboratory',
          title: 'Complete Blood Count',
          date: '09 Sep 2026',
          status: 'Available',
          color: blue,
          icon: Icons.science_rounded,
        ),

        _largeResultCard(
          type: 'Imaging',
          title: 'Chest X-Ray',
          date: '06 Sep 2026',
          status: 'Available',
          color: purple,
          icon: Icons.image_rounded,
        ),

        _largeResultCard(
          type: 'Laboratory',
          title: 'Blood Chemistry Panel',
          date: '02 Sep 2026',
          status: 'Available',
          color: green,
          icon: Icons.biotech_rounded,
        ),
      ],
    );
  }

  // ============================================================
  // VISITS
  // ============================================================

  Widget _visitsTab() {
    return Column(
      key: const ValueKey('visits'),
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          'Visit History',
          'Filter',
        ),

        const SizedBox(height: 12),

        _visitTimeline(
          date: '09 Sep 2026',
          doctor: 'Dr. Ahmed Mohamed',
          department: 'General Medicine',
          type: 'Consultation',
          status: 'Completed',
          color: green,
        ),

        _visitTimeline(
          date: '01 Sep 2026',
          doctor: 'Dr. Mohamed Hassan',
          department: 'Cardiology',
          type: 'Consultation',
          status: 'Completed',
          color: red,
        ),

        _visitTimeline(
          date: '20 Aug 2026',
          doctor: 'Dr. Amina Yusuf',
          department: 'Maternity',
          type: 'Follow-up',
          status: 'Completed',
          color: purple,
        ),

        _visitTimeline(
          date: '03 Aug 2026',
          doctor: 'Dr. Ahmed Mohamed',
          department: 'General Medicine',
          type: 'Consultation',
          status: 'Completed',
          color: blue,
        ),
      ],
    );
  }

  // ============================================================
  // FILTER
  // ============================================================

  Widget _filterRow(
    List<String> labels,
  ) {
    return SizedBox(
      height: 37,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: labels.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: index == 0
                  ? green
                  : Colors.white,
              borderRadius:
                  BorderRadius.circular(12),
              border: Border.all(
                color: index == 0
                    ? green
                    : Colors.black.withValues(
                        alpha: 0.04,
                      ),
              ),
            ),
            child: Text(
              labels[index],
              style: TextStyle(
                color: index == 0
                    ? Colors.white
                    : secondaryText,
                fontSize: 9,
                fontWeight:
                    index == 0
                        ? FontWeight.w800
                        : FontWeight.w600,
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================================================
  // STATUS CARDS
  // ============================================================

  Widget _statusCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color background,
  }) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 37,
                height: 37,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 19,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.chevron_right_rounded,
                color: secondaryText,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: darkText,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 5),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 3,
                ),
                child: Text(
                  subtitle,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ALLERGY
  // ============================================================

  Widget _allergyCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4E8),
              borderRadius:
                  BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: orange,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Medication Allergy',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Penicillin',
                  style: TextStyle(
                    color: orange,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Reaction recorded in your medical history.',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: secondaryText,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CONDITIONS
  // ============================================================

  Widget _conditionsCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _conditionRow(
            'Hypertension',
            'Active',
            red,
          ),
          const SizedBox(height: 8),
          _conditionRow(
            'Previous anemia',
            'History',
            blue,
          ),
        ],
      ),
    );
  }

  Widget _conditionRow(
    String title,
    String status,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: darkText,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Container(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.09),
            borderRadius:
                BorderRadius.circular(9),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: color,
              fontSize: 8,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // MEDICATION PREVIEW
  // ============================================================

  Widget _medicationPreview({
    required IconData icon,
    required String name,
    required String dose,
    required String frequency,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.09),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$dose  •  $frequency',
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8.5,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: secondaryText,
            size: 20,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RESULT PREVIEW
  // ============================================================

  Widget _resultPreview({
    required IconData icon,
    required String title,
    required String department,
    required String date,
    required String status,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.09),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$department  •  $date',
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: lightGreen,
              borderRadius:
                  BorderRadius.circular(9),
            ),
            child: Text(
              status,
              style: const TextStyle(
                color: green,
                fontSize: 8,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CURRENT ADMISSION
  // ============================================================

  Widget _currentAdmission() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFF0F8F3),
            Colors.white,
          ],
        ),
        borderRadius:
            BorderRadius.circular(21),
        border: Border.all(
          color: green.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 51,
            height: 51,
            decoration: BoxDecoration(
              color: lightGreen,
              borderRadius:
                  BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.local_hotel_rounded,
              color: green,
              size: 27,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Hospital Stay',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'No active admission',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 9.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F4F2),
              borderRadius:
                  BorderRadius.circular(10),
            ),
            child: const Text(
              'View',
              style: TextStyle(
                color: darkGreen,
                fontSize: 8.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // QUICK ACTIONS
  // ============================================================

  Widget _quickHealthActions() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          'Quick Health Actions',
          '',
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _quickAction(
                Icons.science_rounded,
                'Lab Results',
                blue,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _quickAction(
                Icons.medication_rounded,
                'Prescriptions',
                purple,
              ),
            ),
                    Expanded(
              child: _quickAction(
                Icons.description_rounded,
                'Records',
                green,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _quickAction(
    IconData icon,
    String title,
    Color color,
  ) {
    return Container(
      height: 88,
      padding: const EdgeInsets.all(10),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 23,
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: darkText,
              fontSize: 9,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RECORD CARD
  // ============================================================

  Widget _recordCard({
    required String title,
    required String subtitle,
    required String doctor,
    required String department,
    required String date,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 47,
            height: 47,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.09),
              borderRadius:
                  BorderRadius.circular(15),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$doctor  •  $department',
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Text(
                date,
                style: const TextStyle(
                  color: secondaryText,
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Icon(
                Icons.chevron_right_rounded,
                color: secondaryText,
                size: 19,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LARGE MEDICATION CARD
  // ============================================================

  Widget _largeMedicationCard({
    required String name,
    required String strength,
    required String instructions,
    required String frequency,
    required String duration,
    required String prescribedBy,
    required String status,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color:
                      color.withValues(alpha: 0.09),
                  borderRadius:
                      BorderRadius.circular(16),
                ),
                child: Icon(
                  Icons.medication_rounded,
                  color: color,
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: darkText,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      strength,
                      style: TextStyle(
                        color: color,
                        fontSize: 10,
                        fontWeight:
                            FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color:
                      lightGreen,
                  borderRadius:
                      BorderRadius.circular(9),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: green,
                    fontSize: 8,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          Text(
            instructions,
            style: const TextStyle(
              color: darkText,
              fontSize: 10,
              height: 1.35,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              Expanded(
                child: _miniInfo(
                  'Frequency',
                  frequency,
                ),
              ),
              Expanded(
                child: _miniInfo(
                  'Duration',
                  duration,
                ),
              ),
              Expanded(
                child: _miniInfo(
                  'Prescribed by',
                  prescribedBy,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniInfo(
    String label,
    String value,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: secondaryText,
            fontSize: 7.5,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: darkText,
            fontSize: 8.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // LARGE RESULT
  // ============================================================

  Widget _largeResultCard({
    required String type,
    required String title,
    required String date,
    required String status,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color:
                  color.withValues(alpha: 0.09),
              borderRadius:
                  BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: color,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  type.toUpperCase(),
                  style: TextStyle(
                    color: color,
                    fontSize: 7.5,
                    fontWeight:
                        FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 12,
                    fontWeight:
                        FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8.5,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: const BoxDecoration(
                  color: lightGreen,
                  borderRadius:
                      BorderRadius.all(
                    Radius.circular(9),
                  ),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: green,
                    fontSize: 8,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 17,
                color: secondaryText,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // VISIT TIMELINE
  // ============================================================

  Widget _visitTimeline({
    required String date,
    required String doctor,
    required String department,
    required String type,
    required String status,
    required Color color,
  }) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 11),
      padding:
          const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color:
                      color.withValues(alpha: 0.09),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.calendar_month_rounded,
                  color: color,
                  size: 20,
                ),
              ),
              const SizedBox(height: 7),
              Container(
                width: 2,
                height: 35,
                color: color.withValues(
                  alpha: 0.12,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        date,
                        style:
                            const TextStyle(
                          color: darkText,
                          fontSize: 11,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                    ),
                    Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration:
                          const BoxDecoration(
                        color: lightGreen,
                        borderRadius:
                            BorderRadius.all(
                          Radius.circular(9),
                        ),
                      ),
                      child: Text(
                        status,
                        style:
                            const TextStyle(
                          color: green,
                          fontSize: 8,
                          fontWeight:
                              FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  doctor,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$department  •  $type',
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION HEADER
  // ============================================================

  Widget _sectionHeader(
    String title,
    String action,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: darkText,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        if (action.isNotEmpty) ...[
          Text(
            action,
            style: const TextStyle(
              color: green,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(width: 3),
          const Icon(
            Icons.arrow_forward_rounded,
            color: green,
            size: 14,
          ),
        ],
      ],
    );
  }

  // ============================================================
  // CARD
  // ============================================================

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: Colors.black.withValues(
          alpha: 0.035,
        ),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(
            alpha: 0.025,
          ),
          blurRadius: 17,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}