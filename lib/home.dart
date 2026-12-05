import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primaryGreen = Color(0xFF009E49);
  static const Color darkGreen = Color(0xFF007A38);
  static const Color lightGreen = Color(0xFFEAF7EF);

  static const Color emergencyRed = Color(0xFFD71920);
  static const Color emergencyLight = Color(0xFFFFEFF0);

  static const Color darkText = Color(0xFF17212A);
  static const Color secondaryText = Color(0xFF61707A);
  static const Color pageBackground = Color(0xFFF7FAF8);

  // ------------------------------------------------------------
  // ONLINE IMAGES
  // ------------------------------------------------------------

  static const String heroImage =
      'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d'
      '?auto=format&fit=crop&w=1400&q=90';

  static const String doctorImage =
      'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d'
      '?auto=format&fit=crop&w=700&q=90';

  static const String ambulanceImage =
      'https://images.unsplash.com/photo-1587745416684-47953f16f02f'
      '?auto=format&fit=crop&w=900&q=90';

  static const String mentalHealthImage =
      'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e'
      '?auto=format&fit=crop&w=900&q=90';

  static const String maternityImage =
      'https://images.unsplash.com/photo-1531988042231-d39a9cc12a9a'
      '?auto=format&fit=crop&w=900&q=90';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: _buildHeader(),
          ),

          SliverToBoxAdapter(
            child: _buildHero(),
          ),

          SliverToBoxAdapter(
            child: _buildQuickActions(),
          ),

          SliverToBoxAdapter(
            child: _buildUpcomingAppointment(),
          ),

          SliverToBoxAdapter(
            child: _buildDepartments(),
          ),

          SliverToBoxAdapter(
            child: _buildEmergencyBanner(),
          ),

          SliverToBoxAdapter(
            child: _buildNewsSection(),
          ),

          SliverToBoxAdapter(
            child: _buildHealthSection(),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 35),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          18,
          15,
          18,
          15,
        ),
        child: Row(
          children: [
            // LOCAL HOSPITAL LOGO
            Container(
              width: 62,
              height: 62,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.045,
                    ),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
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
                    color: primaryGreen,
                    size: 34,
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            const Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'HARGEISA',
                    style: TextStyle(
                      color: emergencyRed,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.2,
                      height: 1,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'GROUP HOSPITAL',
                    style: TextStyle(
                      color: primaryGreen,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.45,
                      height: 1,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Caring for a Healthier Somaliland',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: secondaryText,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            _headerAction(
              icon: Icons.search_rounded,
              onTap: () {},
            ),

            const SizedBox(width: 9),

            Stack(
              clipBehavior: Clip.none,
              children: [
                _headerAction(
                  icon: Icons.notifications_rounded,
                  onTap: () {},
                ),
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    width: 21,
                    height: 21,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: emergencyRed,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerAction({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Ink(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: lightGreen,
            borderRadius: BorderRadius.circular(17),
          ),
          child: Icon(
            icon,
            color: darkGreen,
            size: 25,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HERO
  // ============================================================

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Container(
        height: 258,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: primaryGreen.withValues(
                alpha: 0.16,
              ),
              blurRadius: 25,
              offset: const Offset(0, 11),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                heroImage,
                fit: BoxFit.cover,
                errorBuilder: (
                  context,
                  error,
                  stackTrace,
                ) {
                  return Container(
                    decoration:
                        const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF006E35),
                          Color(0xFF33B56E),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  );
                },
              ),
            ),

            // GREEN GRADIENT
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      darkGreen.withValues(alpha: 0.92),
                      primaryGreen.withValues(alpha: 0.60),
                      Colors.transparent,
                    ],
                    stops: const [
                      0.0,
                      0.58,
                      1.0,
                    ],
                  ),
                ),
              ),
            ),

            // TOP LABEL
            const Positioned(
              top: 20,
              left: 20,
              child: Text(
                'YOUR HEALTH, OUR PRIORITY',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                ),
              ),
            ),

            // MAIN TITLE
            const Positioned(
              left: 20,
              top: 47,
              child: Text(
                'Quality Healthcare\nFor A Brighter\nTomorrow',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  height: 1.04,
                ),
              ),
            ),

            // SUBTITLE
            const Positioned(
              left: 20,
              top: 144,
              child: Text(
                'Expert Care  •  Modern Facilities  •  A Healthier Somaliland',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8.3,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // BOOK APPOINTMENT BUTTON
            Positioned(
              left: 20,
              bottom: 31,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius:
                      BorderRadius.circular(17),
                  onTap: () {},
                  child: Ink(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: primaryGreen,
                      borderRadius:
                          BorderRadius.circular(17),
                    ),
                    child: const Row(
                      children: [
                        Text(
                          'Book Appointment',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight:
                                FontWeight.w900,
                          ),
                        ),
                        SizedBox(width: 9),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 17,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // PEOPLE / CARE / COMMUNITY
            Positioned(
              right: 13,
              bottom: 28,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(
                    alpha: 0.92,
                  ),
                  borderRadius:
                      BorderRadius.circular(21),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.groups_rounded,
                      size: 15,
                      color: darkGreen,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'People  •  Care  •  Community',
                      style: TextStyle(
                        color: darkText,
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // SLIDER INDICATORS
            Positioned(
              bottom: 8,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  _heroDot(true),
                  _heroDot(false),
                  _heroDot(false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroDot(bool active) {
    return Container(
      width: active ? 9 : 7,
      height: active ? 9 : 7,
      margin: const EdgeInsets.symmetric(
        horizontal: 3,
      ),
      decoration: BoxDecoration(
        color: active
            ? primaryGreen
            : Colors.white.withValues(
                alpha: 0.72,
              ),
        shape: BoxShape.circle,
      ),
    );
  }

  // ============================================================
  // QUICK ACTIONS
  // ============================================================

  Widget _buildQuickActions() {
    final actions = [
      _QuickAction(
        icon: Icons.calendar_month_rounded,
        title: 'Book\nAppointment',
        color: primaryGreen,
        background: const Color(0xFFE8F8EF),
      ),
      _QuickAction(
        icon: Icons.person_search_rounded,
        title: 'Find\nDoctor',
        color: primaryGreen,
        background: const Color(0xFFF0F5F2),
      ),
      _QuickAction(
        icon: Icons.local_hospital_rounded,
        title: 'Departments',
        color: primaryGreen,
        background: const Color(0xFFEAF7EF),
      ),
      _QuickAction(
        icon: Icons.emergency_rounded,
        title: 'Emergency',
        color: emergencyRed,
        background: const Color(0xFFFFEEEE),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        22,
      ),
      child: Row(
        children: [
          for (int i = 0; i < actions.length; i++) ...[
            Expanded(
              child: _quickActionCard(actions[i]),
            ),
            if (i != actions.length - 1)
              const SizedBox(width: 10),
          ],
        ],
      ),
    );
  }

  Widget _quickActionCard(
    _QuickAction action,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(19),
        child: Ink(
          height: 121,
          decoration: BoxDecoration(
            color: action.background,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: Colors.white,
              width: 1.2,
            ),
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  action.icon,
                  color: action.color,
                  size: 25,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                action.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: darkText,
                  fontSize: 10.5,
                  height: 1.08,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // UPCOMING APPOINTMENT
  // ============================================================

  Widget _buildUpcomingAppointment() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        24,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            title: 'Upcoming Appointment',
            action: 'View All',
          ),
          const SizedBox(height: 11),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: _cardDecoration(),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(18),
                  child: Image.network(
                    doctorImage,
                    width: 79,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return Container(
                        width: 79,
                        height: 96,
                        color: lightGreen,
                        child: const Icon(
                          Icons.person_rounded,
                          size: 45,
                          color: primaryGreen,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 12),

                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dr. Ahmed Mohamed',
                        maxLines: 1,
                        overflow:
                            TextOverflow.ellipsis,
                        style: TextStyle(
                          color: darkText,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'General Medicine',
                        style: TextStyle(
                          color: secondaryText,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 11),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 13,
                            color: secondaryText,
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              'Tue, 12 Sep 2026',
                              maxLines: 1,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: TextStyle(
                                color: darkText,
                                fontSize: 9.5,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 13,
                            color: secondaryText,
                          ),
                          SizedBox(width: 5),
                          Text(
                            '10:00 AM',
                            style: TextStyle(
                              color: darkText,
                              fontSize: 9.5,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 13,
                            color: secondaryText,
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              'Hargeisa Group Hospital',
                              maxLines: 1,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: TextStyle(
                                color: darkText,
                                fontSize: 9.5,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 6),

                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDDF8E8),
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Confirmed',
                        style: TextStyle(
                          color: primaryGreen,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF5F0),
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'View Details',
                        style: TextStyle(
                          color: darkGreen,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DEPARTMENTS
  // ============================================================

  Widget _buildDepartments() {
    final departments = [
      _Department(
        icon: Icons.medical_services_rounded,
        title: 'General\nMedicine',
        color: primaryGreen,
      ),
      _Department(
        icon: Icons.child_friendly_rounded,
        title: 'Pediatrics',
        color: primaryGreen,
      ),
      _Department(
        icon: Icons.pregnant_woman_rounded,
        title: 'Maternity',
        color: const Color(0xFF7656D9),
      ),
      _Department(
        icon: Icons.content_cut_rounded,
        title: 'Surgery',
        color: const Color(0xFF147D9A),
      ),
      _Department(
        icon: Icons.image_rounded,
        title: 'Radiology',
        color: const Color(0xFF4267DA),
      ),
      _Department(
        icon: Icons.favorite_rounded,
        title: 'Cardiology',
        color: const Color(0xFFE84962),
      ),
      _Department(
        icon: Icons.medical_services_rounded,
        title: 'Dental',
        color: const Color(0xFF3F62D5),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 25,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
            ),
            child: _sectionHeader(
              title: 'Our Departments',
              action: 'See All',
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 126,
            child: ListView.separated(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: departments.length + 1,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: 10),
              itemBuilder: (context, index) {
                if (index == departments.length) {
                  return _moreDepartmentCard();
                }

                return _departmentCard(
                  departments[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _departmentCard(
    _Department department,
  ) {
    return Container(
      width: 101,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 12,
      ),
      decoration: _cardDecoration(),
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Container(
            width: 51,
            height: 51,
            decoration: BoxDecoration(
              color: department.color.withValues(
                alpha: 0.08,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              department.icon,
              size: 31,
              color: department.color,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            department.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              color: darkText,
              fontSize: 9.5,
              height: 1.12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _moreDepartmentCard() {
    return Container(
      width: 106,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F8F5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: primaryGreen.withValues(
            alpha: 0.08,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
        children: [
          Container(
            width: 51,
            height: 51,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward_rounded,
              color: primaryGreen,
              size: 25,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'More\nDepartments',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: darkText,
              fontSize: 9.5,
              height: 1.12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // EMERGENCY
  // ============================================================

  Widget _buildEmergencyBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        26,
      ),
      child: Container(
        height: 145,
        padding: const EdgeInsets.fromLTRB(
          17,
          17,
          10,
          12,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: emergencyLight,
          border: Border.all(
            color: emergencyRed.withValues(
              alpha: 0.06,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 47,
                        height: 47,
                        decoration: BoxDecoration(
                          color: Colors.white
                              .withValues(alpha: 0.65),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.emergency_rounded,
                          color: emergencyRed,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          '24/7 Emergency Services',
                          maxLines: 2,
                          style: TextStyle(
                            color: emergencyRed,
                            fontSize: 18,
                            height: 1.05,
                            fontWeight:
                                FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  const Padding(
                    padding: EdgeInsets.only(
                      left: 57,
                    ),
                    child: Text(
                      'We are always here when you need us.',
                      style: TextStyle(
                        color: secondaryText,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: emergencyRed,
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                    child: const Row(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.call_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 7),
                        Text(
                          'Call Emergency',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight:
                                FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 4,
              child: Image.network(
                ambulanceImage,
                fit: BoxFit.contain,
                errorBuilder: (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const Icon(
                    Icons.local_shipping_rounded,
                    color: emergencyRed,
                    size: 75,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEALTH NEWS
  // ============================================================

  Widget _buildNewsSection() {
    final newsItems = [
      _NewsItem(
        image: mentalHealthImage,
        category: 'Mental Health',
        title: 'World Mental Health Day',
        description:
            'A healthier mind for a stronger community.',
        date: '10 Oct 2026',
      ),
      _NewsItem(
        image: maternityImage,
        category: 'Maternity',
        title: 'Improved Maternity Services',
        description:
            'For a brighter future for every family.',
        date: '1 Sep 2026',
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 27,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
            ),
            child: _sectionHeader(
              title: 'Health Insights & News',
              action: 'See All',
            ),
          ),

          const SizedBox(height: 11),

          SizedBox(
            height: 145,
            child: ListView.separated(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: newsItems.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: 11),
              itemBuilder: (context, index) {
                return _newsCard(
                  newsItems[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _newsCard(
    _NewsItem item,
  ) {
    return Container(
      width: 290,
      decoration: _cardDecoration(),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: 108,
            height: double.infinity,
            child: Image.network(
              item.image,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return Container(
                  color: lightGreen,
                  child: const Icon(
                    Icons.article_rounded,
                    color: primaryGreen,
                    size: 35,
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                11,
                10,
                10,
                9,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE4F8ED),
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                    child: Text(
                      item.category,
                      style: const TextStyle(
                        color: primaryGreen,
                        fontSize: 8,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    item.title,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: darkText,
                      fontSize: 11.5,
                      height: 1.1,
                      fontWeight:
                          FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Expanded(
                    child: Text(
                      item.description,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: secondaryText,
                        fontSize: 9,
                        height: 1.25,
                        fontWeight:
                            FontWeight.w500,
                      ),
                    ),
                  ),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 12,
                        color: secondaryText,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        item.date,
                        style: const TextStyle(
                          color: secondaryText,
                          fontSize: 8.5,
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ],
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
  // HEALTH AT A GLANCE
  // ============================================================

  Widget _buildHealthSection() {
    final healthItems = [
      _HealthItem(
        icon: Icons.description_rounded,
        title: 'My Records',
        color: primaryGreen,
      ),
      _HealthItem(
        icon: Icons.science_rounded,
        title: 'Lab Results',
        color: const Color(0xFF3C67D8),
      ),
      _HealthItem(
        icon: Icons.medication_rounded,
        title: 'Prescriptions',
        color: const Color(0xFF7958D9),
      ),
      _HealthItem(
        icon: Icons.credit_card_rounded,
        title: 'Bills & Payments',
        color: const Color(0xFFE76C1E),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Your Health at a Glance',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const Text(
                'View All',
                style: TextStyle(
                  color: primaryGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 3),
              const Icon(
                Icons.arrow_forward_rounded,
                color: primaryGreen,
                size: 15,
              ),
            ],
          ),

          const SizedBox(height: 4),

          const Text(
            'Access your medical information securely.',
            style: TextStyle(
              color: secondaryText,
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 11),

          Row(
            children: [
              for (int i = 0;
                  i < healthItems.length;
                  i++) ...[
                Expanded(
                  child: _healthCard(
                    healthItems[i],
                  ),
                ),
                if (i != healthItems.length - 1)
                  const SizedBox(width: 8),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _healthCard(
    _HealthItem item,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          height: 105,
          padding: const EdgeInsets.all(11),
          decoration: _cardDecoration(),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    item.icon,
                    color: item.color,
                    size: 25,
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: secondaryText,
                    size: 18,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                item.title,
                maxLines: 2,
                style: const TextStyle(
                  color: darkText,
                  fontSize: 9.5,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // COMMON SECTION HEADER
  // ============================================================

  Widget _sectionHeader({
    required String title,
    required String action,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: darkText,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: primaryGreen,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 3),
        const Icon(
          Icons.arrow_forward_rounded,
          color: primaryGreen,
          size: 15,
        ),
      ],
    );
  }

  // ============================================================
  // CARD STYLE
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
            alpha: 0.035,
          ),
          blurRadius: 18,
          offset: const Offset(0, 7),
        ),
      ],
    );
  }
}

// ==================================================================
// DATA CLASSES
// ==================================================================

class _QuickAction {
  final IconData icon;
  final String title;
  final Color color;
  final Color background;

  const _QuickAction({
    required this.icon,
    required this.title,
    required this.color,
    required this.background,
  });
}

class _Department {
  final IconData icon;
  final String title;
  final Color color;

  const _Department({
    required this.icon,
    required this.title,
    required this.color,
  });
}

class _NewsItem {
  final String image;
  final String category;
  final String title;
  final String description;
  final String date;

  const _NewsItem({
    required this.image,
    required this.category,
    required this.title,
    required this.description,
    required this.date,
  });
}

class _HealthItem {
  final IconData icon;
  final String title;
  final Color color;

  const _HealthItem({
    required this.icon,
    required this.title,
    required this.color,
  });
}