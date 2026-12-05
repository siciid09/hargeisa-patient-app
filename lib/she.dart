import 'package:flutter/material.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() =>
      _AppointmentsPageState();
}

class _AppointmentsPageState
    extends State<AppointmentsPage>
    with SingleTickerProviderStateMixin {
  // ============================================================
  // BRAND
  // ============================================================

  static const Color green = Color(0xFF009E49);
  static const Color darkGreen = Color(0xFF007A38);
  static const Color lightGreen = Color(0xFFEAF7EF);

  static const Color red = Color(0xFFD71920);
  static const Color lightRed = Color(0xFFFFEFF0);

  static const Color blue = Color(0xFF416FD8);
  static const Color purple = Color(0xFF7658D8);
  static const Color orange = Color(0xFFE57A19);

  static const Color darkText = Color(0xFF17212A);
  static const Color secondaryText = Color(0xFF687780);
  static const Color background = Color(0xFFF7FAF8);

  late final TabController _tabController;

  // ============================================================
  // MOCK DATA
  // ============================================================

  final List<_Appointment> upcoming = [
    _Appointment(
      id: 'APP-001',
      doctorName: 'Dr. Ahmed Mohamed',
      specialty: 'General Medicine',
      department: 'General Medicine',
      date: 'Tue, 12 Sep 2026',
      time: '10:00 AM',
      location: 'Hargeisa Group Hospital',
      room: 'Consultation Room 04',
      type: 'Consultation',
      status: 'Confirmed',
      duration: '30 min',
      image:
          'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d'
          '?auto=format&fit=crop&w=600&q=90',
      reason: 'Routine medical consultation.',
    ),
    _Appointment(
      id: 'APP-002',
      doctorName: 'Dr. Hodan Ali',
      specialty: 'Pediatrics',
      department: 'Pediatrics',
      date: 'Fri, 18 Sep 2026',
      time: '09:30 AM',
      location: 'Hargeisa Group Hospital',
      room: 'Pediatric Clinic 02',
      type: 'Follow-up',
      status: 'Pending',
      duration: '30 min',
      image:
          'https://images.unsplash.com/photo-1594824476967-48c8b964273f'
          '?auto=format&fit=crop&w=600&q=90',
      reason: 'Follow-up visit.',
    ),
  ];

  final List<_Appointment> past = [
    _Appointment(
      id: 'APP-003',
      doctorName: 'Dr. Mohamed Hassan',
      specialty: 'Cardiology',
      department: 'Cardiology',
      date: 'Tue, 01 Sep 2026',
      time: '11:00 AM',
      location: 'Hargeisa Group Hospital',
      room: 'Cardiology Room 03',
      type: 'Consultation',
      status: 'Completed',
      duration: '40 min',
      image:
          'https://images.unsplash.com/photo-1538108149393-fbbd81895907'
          '?auto=format&fit=crop&w=600&q=90',
      reason: 'Cardiology consultation.',
    ),
    _Appointment(
      id: 'APP-004',
      doctorName: 'Dr. Amina Yusuf',
      specialty: 'Maternity',
      department: 'Maternity',
      date: 'Thu, 20 Aug 2026',
      time: '02:00 PM',
      location: 'Hargeisa Group Hospital',
      room: 'Maternity Clinic 01',
      type: 'Follow-up',
      status: 'Completed',
      duration: '30 min',
      image:
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2'
          '?auto=format&fit=crop&w=600&q=90',
      reason: 'Routine follow-up.',
    ),
  ];

  final List<_Appointment> cancelled = [
    _Appointment(
      id: 'APP-005',
      doctorName: 'Dr. Hassan Omar',
      specialty: 'General Medicine',
      department: 'General Medicine',
      date: 'Mon, 10 Aug 2026',
      time: '10:30 AM',
      location: 'Hargeisa Group Hospital',
      room: 'Consultation Room 02',
      type: 'Consultation',
      status: 'Cancelled',
      duration: '30 min',
      image:
          'https://images.unsplash.com/photo-1582750433449-648ed127bb54'
          '?auto=format&fit=crop&w=600&q=90',
      reason: 'General consultation.',
    ),
  ];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: 3,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: NestedScrollView(
        physics: const BouncingScrollPhysics(),
        headerSliverBuilder: (
          context,
          innerBoxIsScrolled,
        ) {
          return [
            _buildHeader(),
          ];
        },
        body: Column(
          children: [
            _buildOverview(),
            _buildTabs(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _appointmentList(
                    upcoming,
                    upcomingTab: true,
                  ),
                  _appointmentList(
                    past,
                    upcomingTab: false,
                  ),
                  _appointmentList(
                    cancelled,
                    upcomingTab: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingButton(),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  SliverAppBar _buildHeader() {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      expandedHeight: 115,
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
                  color:
                      Colors.black.withValues(alpha: 0.05),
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
                  size: 27,
                );
              },
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Appointments',
              style: TextStyle(
                color: darkText,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          _headerButton(
            Icons.search_rounded,
          ),
        ],
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                18,
                0,
                18,
                13,
              ),
              child: const Text(
                'Manage your consultations, visits and follow-ups.',
                style: TextStyle(
                  color: secondaryText,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerButton(
    IconData icon,
  ) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(
        icon,
        color: darkGreen,
        size: 21,
      ),
    );
  }

  // ============================================================
  // OVERVIEW
  // ============================================================

  Widget _buildOverview() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        18,
        15,
        18,
        15,
      ),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: _summaryCard(
              value: '${upcoming.length}',
              label: 'Upcoming',
              icon: Icons.event_available_rounded,
              color: green,
              background: lightGreen,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: _summaryCard(
              value: '${past.length}',
              label: 'Completed',
              icon: Icons.task_alt_rounded,
              color: blue,
              background: const Color(0xFFEEF4FF),
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: _summaryCard(
              value: '${cancelled.length}',
              label: 'Cancelled',
              icon: Icons.event_busy_rounded,
              color: red,
              background: lightRed,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard({
    required String value,
    required String label,
    required IconData icon,
    required Color color,
    required Color background,
  }) {
    return Container(
      height: 88,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              height: 1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color: secondaryText,
              fontSize: 8,
              fontWeight: FontWeight.w700,
            ),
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
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        10,
      ),
      child: Container(
        height: 48,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F5F2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: TabBar(
          controller: _tabController,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.black.withValues(alpha: 0.05),
                blurRadius: 7,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          labelColor: darkGreen,
          unselectedLabelColor: secondaryText,
          labelStyle: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
          ),
          unselectedLabelStyle:
              const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // LIST
  // ============================================================

  Widget _appointmentList(
    List<_Appointment> appointments, {
    required bool upcomingTab,
  }) {
    if (appointments.isEmpty) {
      return _emptyState(
        upcomingTab
            ? 'No upcoming appointments'
            : 'Nothing here yet',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        18,
        17,
        18,
        115,
      ),
      physics: const BouncingScrollPhysics(),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appointment =
            appointments[index];

        return Padding(
          padding: const EdgeInsets.only(
            bottom: 13,
          ),
          child: _appointmentCard(
            appointment,
            upcomingTab: upcomingTab,
          ),
        );
      },
    );
  }

  // ============================================================
  // APPOINTMENT CARD
  // ============================================================

  Widget _appointmentCard(
    _Appointment appointment, {
    required bool upcomingTab,
  }) {
    final color =
        _statusColor(appointment.status);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          _showAppointmentDetails(
            appointment,
          );
        },
        borderRadius: BorderRadius.circular(25),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.black.withValues(
                alpha: 0.035,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: 0.032,
                ),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  13,
                  13,
                  13,
                  12,
                ),
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    _doctorImage(
                      appointment.image,
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  appointment.doctorName,
                                  maxLines: 2,
                                  overflow:
                                      TextOverflow.ellipsis,
                                  style:
                                      const TextStyle(
                                    color: darkText,
                                    fontSize: 15,
                                    height: 1.1,
                                    fontWeight:
                                        FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              _statusBadge(
                                appointment.status,
                                color,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            appointment.specialty,
                            style:
                                const TextStyle(
                              color: secondaryText,
                              fontSize: 10,
                              fontWeight:
                                  FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 11),
                          _appointmentInfo(
                            Icons.calendar_today_outlined,
                            appointment.date,
                          ),
                          const SizedBox(height: 6),
                          _appointmentInfo(
                            Icons.access_time_rounded,
                            appointment.time,
                          ),
                          const SizedBox(height: 6),
                          _appointmentInfo(
                            Icons.location_on_outlined,
                            appointment.location,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: 1,
                margin: const EdgeInsets.symmetric(
                  horizontal: 13,
                ),
                color:
                    Colors.black.withValues(
                  alpha: 0.045,
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  13,
                  10,
                  13,
                  12,
                ),
                child: Row(
                  children: [
                    _appointmentType(
                      appointment.type,
                    ),

                    const Spacer(),

                    if (upcomingTab &&
                        appointment.status !=
                            'Cancelled') ...[
                      _outlineButton(
                        'Reschedule',
                        () {
                          _reschedule(
                            appointment,
                          );
                        },
                      ),
                      const SizedBox(width: 7),
                      _primaryButton(
                        'Details',
                        () {
                          _showAppointmentDetails(
                            appointment,
                          );
                        },
                      ),
                    ] else ...[
                      _outlineButton(
                        'View Details',
                        () {
                          _showAppointmentDetails(
                            appointment,
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _doctorImage(
    String url,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        url,
        width: 82,
        height: 102,
        fit: BoxFit.cover,
        errorBuilder: (
          context,
          error,
          stackTrace,
        ) {
          return Container(
            width: 82,
            height: 102,
            color: lightGreen,
            child: const Icon(
              Icons.person_rounded,
              color: green,
              size: 43,
            ),
          );
        },
      ),
    );
  }

  Widget _appointmentInfo(
    IconData icon,
    String value,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 13,
          color: secondaryText,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: darkText,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(
    String status,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 7.5,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _appointmentType(
    String type,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F6F4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.medical_services_outlined,
            color: secondaryText,
            size: 12,
          ),
          const SizedBox(width: 5),
          Text(
            type,
            style: const TextStyle(
              color: secondaryText,
              fontSize: 8,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _outlineButton(
    String text,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Ink(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F6F2),
            borderRadius:
                BorderRadius.circular(11),
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: darkGreen,
              fontSize: 8,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }

  Widget _primaryButton(
    String text,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Ink(
          padding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: green,
            borderRadius:
                BorderRadius.circular(11),
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // FAB
  // ============================================================

  Widget _buildFloatingButton() {
    return FloatingActionButton.extended(
      onPressed: _openBooking,
      backgroundColor: green,
      foregroundColor: Colors.white,
      elevation: 8,
      icon: const Icon(
        Icons.add_rounded,
        size: 20,
      ),
      label: const Text(
        'Book Appointment',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  // ============================================================
  // DETAILS
  // ============================================================

  void _showAppointmentDetails(
    _Appointment appointment,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              5,
              20,
              25,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _doctorImageLarge(
                    appointment.image,
                  ),
                  const SizedBox(height: 13),
                  Text(
                    appointment.doctorName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: darkText,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    appointment.specialty,
                    style: const TextStyle(
                      color: secondaryText,
                      fontSize: 10.5,
                    ),
                  ),
                  const SizedBox(height: 19),

                  _detailItem(
                    Icons.calendar_today_outlined,
                    'Date',
                    appointment.date,
                  ),
                  _detailItem(
                    Icons.access_time_rounded,
                    'Time',
                    appointment.time,
                  ),
                  _detailItem(
                    Icons.location_on_outlined,
                    'Location',
                    appointment.location,
                  ),
                  _detailItem(
                    Icons.meeting_room_outlined,
                    'Room',
                    appointment.room,
                  ),
                  _detailItem(
                    Icons.medical_services_outlined,
                    'Appointment Type',
                    appointment.type,
                  ),
                  _detailItem(
                    Icons.timelapse_rounded,
                    'Duration',
                    appointment.duration,
                  ),
                  _detailItem(
                    Icons.info_outline_rounded,
                    'Reason',
                    appointment.reason,
                  ),
                  _detailItem(
                    Icons.verified_rounded,
                    'Status',
                    appointment.status,
                  ),

                  if (appointment.status ==
                      'Confirmed') ...[
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Expanded(
                          child: _sheetButton(
                            'Reschedule',
                            false,
                            () {
                              Navigator.pop(
                                context,
                              );
                              _reschedule(
                                appointment,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: _sheetButton(
                            'Cancel',
                            true,
                            () {
                              Navigator.pop(
                                context,
                              );
                              _confirmCancel(
                                appointment,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _doctorImageLarge(
    String url,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(23),
      child: Image.network(
        url,
        width: 100,
        height: 110,
        fit: BoxFit.cover,
        errorBuilder: (
          context,
          error,
          stackTrace,
        ) {
          return Container(
            width: 100,
            height: 110,
            color: lightGreen,
            child: const Icon(
              Icons.person_rounded,
              color: green,
              size: 52,
            ),
          );
        },
      ),
    );
  }

  Widget _detailItem(
    IconData icon,
    String label,
    String value,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 9,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: lightGreen,
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: green,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: secondaryText,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sheetButton(
    String text,
    bool destructive,
    VoidCallback onTap,
  ) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: destructive
            ? lightRed
            : green,
        foregroundColor: destructive
            ? red
            : Colors.white,
        padding: const EdgeInsets.symmetric(
          vertical: 13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  // ============================================================
  // BOOKING FLOW
  // ============================================================

  void _openBooking() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const _BookingPage(),
      ),
    );
  }

  // ============================================================
  // RESCHEDULE
  // ============================================================

  void _reschedule(
    _Appointment appointment,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Reschedule ${appointment.doctorName}',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          behavior:
              SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(14),
          ),
        ),
      );
  }

  // ============================================================
  // CANCEL
  // ============================================================

  void _confirmCancel(
    _Appointment appointment,
  ) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(23),
          ),
          title: const Text(
            'Cancel appointment?',
            style: TextStyle(
              color: darkText,
              fontWeight: FontWeight.w900,
            ),
          ),
          content: Text(
            'Are you sure you want to cancel your appointment with ${appointment.doctorName}?',
            style: const TextStyle(
              color: secondaryText,
              fontSize: 11,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Keep Appointment',
                style: TextStyle(
                  color: darkGreen,
                  fontWeight: FontWeight.w800,
                  fontSize: 10,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  final index =
                      upcoming.indexWhere(
                    (item) =>
                        item.id ==
                        appointment.id,
                  );

                  if (index >= 0) {
                    final item =
                        upcoming[index];

                    upcoming.removeAt(index);

                    cancelled.insert(
                      0,
                      item.copyWith(
                        status: 'Cancelled',
                      ),
                    );
                  }
                });

                _showMessage(
                  'Appointment cancelled',
                );
              },
              style:
                  ElevatedButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // EMPTY
  // ============================================================

  Widget _emptyState(
    String title,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: const BoxDecoration(
                color: lightGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                color: green,
                size: 43,
              ),
            ),
            const SizedBox(height: 17),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: darkText,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'Your appointments will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: secondaryText,
                fontSize: 10.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(
    String status,
  ) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return green;
      case 'pending':
        return orange;
      case 'completed':
        return blue;
      case 'cancelled':
        return red;
      default:
        return secondaryText;
    }
  }

  void _showMessage(
    String message,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          behavior:
              SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(14),
          ),
          duration:
              const Duration(milliseconds: 1300),
        ),
      );
  }
}

// ==================================================================
// MODEL
// ==================================================================

class _Appointment {
  final String id;
  final String doctorName;
  final String specialty;
  final String department;
  final String date;
  final String time;
  final String location;
  final String room;
  final String type;
  final String status;
  final String duration;
  final String image;
  final String reason;

  const _Appointment({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.department,
    required this.date,
    required this.time,
    required this.location,
    required this.room,
    required this.type,
    required this.status,
    required this.duration,
    required this.image,
    required this.reason,
  });

  _Appointment copyWith({
    String? status,
  }) {
    return _Appointment(
      id: id,
      doctorName: doctorName,
      specialty: specialty,
      department: department,
      date: date,
      time: time,
      location: location,
      room: room,
      type: type,
      status: status ?? this.status,
      duration: duration,
      image: image,
      reason: reason,
    );
  }
}

// ==================================================================
// BOOKING PAGE
// ==================================================================

class _BookingPage extends StatefulWidget {
  const _BookingPage();

  @override
  State<_BookingPage> createState() =>
      _BookingPageState();
}

class _BookingPageState
    extends State<_BookingPage> {
  static const Color green =
      Color(0xFF009E49);

  static const Color darkGreen =
      Color(0xFF007A38);

  static const Color lightGreen =
      Color(0xFFEAF7EF);

  static const Color darkText =
      Color(0xFF17212A);

  static const Color secondaryText =
      Color(0xFF687780);

  int step = 0;

  String? selectedDepartment;
  String? selectedDoctor;
  DateTime? selectedDate;
  String? selectedTime;

  String appointmentType =
      'Consultation';

  final TextEditingController reasonController =
      TextEditingController();

  final departments = [
    'General Medicine',
    'Pediatrics',
    'Maternity',
    'Surgery',
    'Cardiology',
    'Radiology',
    'Dental',
  ];

  final doctors = [
    'Dr. Ahmed Mohamed',
    'Dr. Hodan Ali',
    'Dr. Mohamed Hassan',
    'Dr. Amina Yusuf',
  ];

  final times = [
    '08:30 AM',
    '09:00 AM',
    '09:30 AM',
    '10:00 AM',
    '10:30 AM',
    '11:00 AM',
    '02:00 PM',
    '02:30 PM',
    '03:00 PM',
  ];

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF7FAF8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: darkText,
          ),
        ),
        title: const Text(
          'Book Appointment',
          style: TextStyle(
            color: darkText,
            fontSize: 19,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: Column(
        children: [
          _progress(),
          Expanded(
            child: _buildStep(),
          ),
          _bottomBar(),
        ],
      ),
    );
  }

  Widget _progress() {
    final labels = [
      'Department',
      'Doctor',
      'Date',
      'Details',
      'Confirm',
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(
        14,
        13,
        14,
        13,
      ),
      color: Colors.white,
      child: Row(
        children: [
          for (int i = 0;
              i < labels.length;
              i++) ...[
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: 27,
                    height: 27,
                    alignment:
                        Alignment.center,
                    decoration: BoxDecoration(
                      color: i <= step
                          ? green
                          : const Color(
                              0xFFE8EFEB,
                            ),
                      shape:
                          BoxShape.circle,
                    ),
                    child: i < step
                        ? const Icon(
                            Icons.check_rounded,
                            color:
                                Colors.white,
                            size: 15,
                          )
                        : Text(
                            '${i + 1}',
                            style:
                                TextStyle(
                              color: i == step
                                  ? Colors
                                      .white
                                  : secondaryText,
                              fontSize: 8.5,
                              fontWeight:
                                  FontWeight
                                      .w800,
                            ),
                          ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[i],
                    style: TextStyle(
                      color: i == step
                          ? darkGreen
                          : secondaryText,
                      fontSize: 7,
                      fontWeight: i == step
                          ? FontWeight.w800
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (i <
                labels.length - 1)
              Container(
                width: 11,
                height: 1,
                margin:
                    const EdgeInsets.only(
                  bottom: 17,
                ),
                color: i < step
                    ? green
                    : const Color(
                        0xFFDCE5DF,
                      ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildStep() {
    switch (step) {
      case 0:
        return _departmentStep();
      case 1:
        return _doctorStep();
      case 2:
        return _dateStep();
      case 3:
        return _detailsStep();
      default:
        return _confirmStep();
    }
  }

  // ============================================================
  // DEPARTMENT STEP
  // ============================================================

  Widget _departmentStep() {
    return ListView(
      key:
          const ValueKey('department-step'),
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        _heading(
          'Choose a Department',
          'Select the service you would like to visit.',
        ),
        const SizedBox(height: 17),

        ...departments.map(
          (department) {
            final selected =
                selectedDepartment ==
                    department;

            return Padding(
              padding:
                  const EdgeInsets.only(
                bottom: 9,
              ),
              child: _selection(
                title: department,
                subtitle:
                    'View available doctors',
                icon: Icons
                    .local_hospital_rounded,
                selected: selected,
                onTap: () {
                  setState(() {
                    selectedDepartment =
                        department;
                  });
                },
              ),
            );
          },
        ),
      ],
    );
  }

  // ============================================================
  // DOCTOR STEP
  // ============================================================

  Widget _doctorStep() {
    return ListView(
      key: const ValueKey('doctor-step'),
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        _heading(
          'Choose a Doctor',
          'Select the doctor you prefer.',
        ),
        const SizedBox(height: 17),

        ...doctors.map(
          (doctor) {
            final selected =
                selectedDoctor ==
                    doctor;

            return Padding(
              padding:
                  const EdgeInsets.only(
                bottom: 11,
              ),
              child: _doctorChoice(
                doctor,
                selected,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _doctorChoice(
    String doctor,
    bool selected,
  ) {
    final first =
        doctor == 'Dr. Ahmed Mohamed';

    final image = first
        ? 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d'
          '?auto=format&fit=crop&w=500&q=90'
        : 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2'
          '?auto=format&fit=crop&w=500&q=90';

    return InkWell(
      onTap: () {
        setState(() {
          selectedDoctor = doctor;
        });
      },
      borderRadius:
          BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? green
                : Colors.black
                    .withValues(
                    alpha: 0.045,
                  ),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(17),
              child: Image.network(
                image,
                width: 66,
                height: 78,
                fit: BoxFit.cover,
                errorBuilder: (
                  context,
                  error,
                  stackTrace,
                ) {
                  return Container(
                    width: 66,
                    height: 78,
                    color: lightGreen,
                    child: const Icon(
                      Icons.person_rounded,
                      color: green,
                      size: 35,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor,
                    style:
                        const TextStyle(
                      color: darkText,
                      fontSize: 13,
                      fontWeight:
                          FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    selectedDepartment ??
                        'General Medicine',
                    style:
                        const TextStyle(
                      color: secondaryText,
                      fontSize: 9.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Available for consultation',
                    style:
                        TextStyle(
                      color: green,
                      fontSize: 8.5,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: selected
                    ? green
                    : const Color(
                        0xFFF0F4F1,
                      ),
                shape:
                    BoxShape.circle,
              ),
              child: selected
                  ? const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 15,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // DATE
  // ============================================================

  Widget _dateStep() {
    return ListView(
      key: const ValueKey('date-step'),
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        _heading(
          'Choose Date & Time',
          'Select an available appointment slot.',
        ),

        const SizedBox(height: 18),

        const Text(
          'Date',
          style: TextStyle(
            color: darkText,
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection:
                Axis.horizontal,
            physics:
                const BouncingScrollPhysics(),
            itemCount: 7,
            separatorBuilder:
                (_, __) =>
                    const SizedBox(
              width: 8,
            ),
            itemBuilder:
                (context, index) {
              final date =
                  DateTime.now().add(
                Duration(
                  days: index + 1,
                ),
              );

              final selected =
                  selectedDate?.day ==
                      date.day;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate =
                        date;
                  });
                },
                child: Container(
                  width: 70,
                  padding:
                      const EdgeInsets.all(9),
                  decoration:
                      BoxDecoration(
                    color: selected
                        ? green
                        : Colors.white,
                    borderRadius:
                        BorderRadius
                            .circular(
                      17,
                    ),
                    border: Border.all(
                      color: selected
                          ? green
                          : Colors.black
                              .withValues(
                              alpha: 0.04,
                            ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,
                    children: [
                      Text(
                        _weekday(date),
                        style: TextStyle(
                          color: selected
                              ? Colors
                                  .white70
                              : secondaryText,
                          fontSize: 8,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      Text(
                        '${date.day}',
                        style: TextStyle(
                          color: selected
                              ? Colors.white
                              : darkText,
                          fontSize: 19,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        _month(date),
                        style: TextStyle(
                          color: selected
                              ? Colors
                                  .white70
                              : secondaryText,
                          fontSize: 8,
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 23),

        const Text(
          'Available Time',
          style: TextStyle(
            color: darkText,
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 10),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              times.map(
            (time) {
              final selected =
                  selectedTime ==
                      time;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTime =
                        time;
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 13,
                    vertical: 10,
                  ),
                  decoration:
                      BoxDecoration(
                    color: selected
                        ? green
                        : Colors.white,
                    borderRadius:
                        BorderRadius
                            .circular(
                      13,
                    ),
                    border: Border.all(
                      color: selected
                          ? green
                          : Colors.black
                              .withValues(
                              alpha: 0.04,
                            ),
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : darkText,
                      fontSize: 9,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                ),
              );
            },
          ).toList(),
        ),
      ],
    );
  }

  // ============================================================
  // DETAILS
  // ============================================================

  Widget _detailsStep() {
    return ListView(
      key:
          const ValueKey('details-step'),
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        _heading(
          'Appointment Details',
          'Tell us about your visit.',
        ),

        const SizedBox(height: 18),

        const Text(
          'Appointment Type',
          style: TextStyle(
            color: darkText,
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: _typeChoice(
                'Consultation',
                Icons.medical_services_outlined,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _typeChoice(
                'Follow-up',
                Icons.event_repeat_rounded,
              ),
            ),
          ],
        ),

        const SizedBox(height: 21),

        const Text(
          'Reason for Visit',
          style: TextStyle(
            color: darkText,
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 9),

        TextField(
          controller:
              reasonController,
          maxLines: 5,
          decoration:
              InputDecoration(
            hintText:
                'Describe the reason for your visit...',
            hintStyle:
                const TextStyle(
              color: secondaryText,
              fontSize: 10.5,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.all(
              15,
            ),
            border:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(
                17,
              ),
              borderSide:
                  BorderSide.none,
            ),
            enabledBorder:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(
                17,
              ),
              borderSide:
                  BorderSide(
                color: Colors.black
                    .withValues(
                  alpha: 0.035,
                ),
              ),
            ),
            focusedBorder:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(
                17,
              ),
              borderSide:
                  const BorderSide(
                color: green,
                width: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _typeChoice(
    String type,
    IconData icon,
  ) {
    final selected =
        appointmentType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          appointmentType = type;
        });
      },
      child: Container(
        height: 92,
        padding:
            const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: selected
              ? lightGreen
              : Colors.white,
          borderRadius:
              BorderRadius.circular(17),
          border: Border.all(
            color: selected
                ? green
                : Colors.black
                    .withValues(
                    alpha: 0.04,
                  ),
          ),
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: selected
                  ? green
                  : secondaryText,
              size: 23,
            ),
            const Spacer(),
            Text(
              type,
              style: TextStyle(
                color: selected
                    ? darkGreen
                    : darkText,
                fontSize: 9.5,
                fontWeight:
                    FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // CONFIRM
  // ============================================================

  Widget _confirmStep() {
    return ListView(
      key:
          const ValueKey('confirm-step'),
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        _heading(
          'Review Appointment',
          'Please confirm your information.',
        ),

        const SizedBox(height: 17),

        Container(
          padding:
              const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(
              22,
            ),
          ),
          child: Column(
            children: [
              _summaryRow(
                'Department',
                selectedDepartment ??
                    'Not selected',
              ),
              _summaryDivider(),
              _summaryRow(
                'Doctor',
                selectedDoctor ??
                    'Not selected',
              ),
              _summaryDivider(),
              _summaryRow(
                'Date',
                selectedDate == null
                    ? 'Not selected'
                    : '${_weekday(selectedDate!)} ${selectedDate!.day} ${_month(selectedDate!)}',
              ),
              _summaryDivider(),
              _summaryRow(
                'Time',
                selectedTime ??
                    'Not selected',
              ),
              _summaryDivider(),
              _summaryRow(
                'Type',
                appointmentType,
              ),
              _summaryDivider(),
              _summaryRow(
                'Location',
                'Hargeisa Group Hospital',
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        if (reasonController
            .text
            .trim()
            .isNotEmpty)
          Container(
            padding:
                const EdgeInsets.all(
              14,
            ),
            decoration:
                BoxDecoration(
              color: lightGreen,
              borderRadius:
                  BorderRadius.circular(
                17,
              ),
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reason for Visit',
                  style:
                      TextStyle(
                    color: darkGreen,
                    fontSize: 9,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  reasonController
                      .text
                      .trim(),
                  style:
                      const TextStyle(
                    color: darkText,
                    fontSize: 10,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _summaryRow(
    String label,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style:
                  const TextStyle(
                color: secondaryText,
                fontSize: 9.5,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign:
                  TextAlign.right,
              style:
                  const TextStyle(
                color: darkText,
                fontSize: 9.5,
                fontWeight:
                    FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryDivider() {
    return Divider(
      height: 1,
      color:
          Colors.black.withValues(
        alpha: 0.045,
      ),
    );
  }

  // ============================================================
  // BOTTOM BAR
  // ============================================================

  Widget _bottomBar() {
    return Container(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        11,
        18,
        18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withValues(
              alpha: 0.07,
            ),
            blurRadius: 18,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          if (step > 0) ...[
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    step--;
                  });
                },
                style:
                    OutlinedButton.styleFrom(
                  foregroundColor:
                      darkGreen,
                  side:
                      const BorderSide(
                    color: Color(
                      0xFFD8E8DF,
                    ),
                  ),
                  padding:
                      const EdgeInsets
                          .symmetric(
                    vertical: 13,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      14,
                    ),
                  ),
                ),
                child: const Text(
                  'Back',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 9),
          ],
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed:
                  _continue,
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    green,
                foregroundColor:
                    Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets
                        .symmetric(
                  vertical: 13,
                ),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    14,
                  ),
                ),
              ),
              child: Text(
                step == 4
                    ? 'Confirm Appointment'
                    : 'Continue',
                style:
                    const TextStyle(
                  fontSize: 10,
                  fontWeight:
                      FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _continue() {
    if (step == 0 &&
        selectedDepartment ==
            null) {
      _error(
        'Please select a department.',
      );
      return;
    }

    if (step == 1 &&
        selectedDoctor == null) {
      _error(
        'Please select a doctor.',
      );
      return;
    }

    if (step == 2 &&
        (selectedDate == null ||
            selectedTime == null)) {
      _error(
        'Please select a date and time.',
      );
      return;
    }

    if (step < 4) {
      setState(() {
        step++;
      });

      return;
    }

    _success();
  }

  void _success() {
    showDialog<void>(
      context: context,
      barrierDismissible:
          false,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              24,
            ),
          ),
          content:
              Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration:
                    const BoxDecoration(
                  color: lightGreen,
                  shape:
                      BoxShape.circle,
                ),
                child:
                    const Icon(
                  Icons
                      .check_rounded,
                  color: green,
                  size: 38,
                ),
              ),
              const SizedBox(
                  height: 15),
              const Text(
                'Appointment Requested',
                textAlign:
                    TextAlign.center,
                style:
                    TextStyle(
                  color:
                      darkText,
                  fontSize: 18,
                  fontWeight:
                      FontWeight
                          .w900,
                ),
              ),
              const SizedBox(
                  height: 7),
              const Text(
                'Your appointment request has been submitted successfully.',
                textAlign:
                    TextAlign.center,
                style:
                    TextStyle(
                  color:
                      secondaryText,
                  fontSize:
                      10.5,
                  height:
                      1.4,
                ),
              ),
              const SizedBox(
                  height: 19),
              SizedBox(
                width:
                    double.infinity,
                child:
                    ElevatedButton(
                  onPressed:
                      () {
                    Navigator
                        .pop(
                      context,
                    );
                    Navigator
                        .pop(
                      context,
                    );
                  },
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        green,
                    foregroundColor:
                        Colors.white,
                    elevation: 0,
                    padding:
                        const EdgeInsets
                            .symmetric(
                      vertical:
                          13,
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                        14,
                      ),
                    ),
                  ),
                  child:
                      const Text(
                    'Done',
                    style:
                        TextStyle(
                      fontSize:
                          10.5,
                      fontWeight:
                          FontWeight
                              .w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // UI HELPERS
  // ============================================================

  Widget _heading(
    String title,
    String subtitle,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style:
              const TextStyle(
            color: darkText,
            fontSize: 20,
            fontWeight:
                FontWeight.w900,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style:
              const TextStyle(
            color: secondaryText,
            fontSize: 10.5,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  Widget _selection({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
          BorderRadius.circular(
        17,
      ),
      child: Container(
        padding:
            const EdgeInsets.all(
          12,
        ),
        decoration:
            BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            17,
          ),
          border: Border.all(
            color: selected
                ? green
                : Colors.black
                    .withValues(
                    alpha: 0.04,
                  ),
            width:
                selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration:
                  BoxDecoration(
                color: selected
                    ? lightGreen
                    : const Color(
                        0xFFF3F7F4,
                      ),
                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
              ),
              child: Icon(
                icon,
                color: selected
                    ? green
                    : secondaryText,
                size: 21,
              ),
            ),
            const SizedBox(
                width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  Text(
                    title,
                    style:
                        const TextStyle(
                      color:
                          darkText,
                      fontSize:
                          11,
                      fontWeight:
                          FontWeight
                              .w800,
                    ),
                  ),
                  const SizedBox(
                      height: 3),
                  Text(
                    subtitle,
                    style:
                        const TextStyle(
                      color:
                          secondaryText,
                      fontSize:
                          8.5,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 23,
              height: 23,
              decoration:
                  BoxDecoration(
                color: selected
                    ? green
                    : const Color(
                        0xFFF0F4F1,
                      ),
                shape:
                    BoxShape.circle,
              ),
              child: selected
                  ? const Icon(
                      Icons
                          .check_rounded,
                      color: Colors
                          .white,
                      size: 15,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  String _weekday(
    DateTime date,
  ) {
    const days = [
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun',
    ];

    return days[
        date.weekday - 1];
  }

  String _month(
    DateTime date,
  ) {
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

    return months[
        date.month - 1];
  }

  void _error(
    String message,
  ) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style:
              const TextStyle(
            fontWeight:
                FontWeight.w600,
          ),
        ),
        behavior:
            SnackBarBehavior
                .floating,
        margin:
            const EdgeInsets.all(
          16,
        ),
        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
            14,
          ),
        ),
      ),
    );
  }
}