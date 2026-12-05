import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/doctors/doctors_departments_models.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import 'doctors_departments_controller.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// DOCTORS & DEPARTMENTS PAGE — PRODUCTION
/// ============================================================
///
/// One consolidated page for:
/// - Real doctors from /staff
/// - Real departments from /departments
/// - Search
/// - Department filtering
/// - Pull-to-refresh
/// - Loading / empty / error / signed-out states
///
/// This page does not create fake data.
/// ============================================================
class DoctorsDepartmentsPage extends StatefulWidget {
  final ApiClient? apiClient;
  final AuthService? authService;

  /// Optional callback used by the Appointments feature.
  /// Pass the selected doctor/department to the existing booking flow.
  final void Function({
    String? doctorId,
    String? departmentId,
  })? onBookAppointment;

  const DoctorsDepartmentsPage({
    super.key,
    this.apiClient,
    this.authService,
    this.onBookAppointment,
  });

  @override
  State<DoctorsDepartmentsPage> createState() =>
      _DoctorsDepartmentsPageState();
}

class _DoctorsDepartmentsPageState
    extends State<DoctorsDepartmentsPage> {
  static const Color _primary = Color(0xFF009E49);
  static const Color _darkGreen = Color(0xFF007A38);
  static const Color _lightGreen = Color(0xFFEAF7EF);
  static const Color _background = Color(0xFFF7FAF8);
  static const Color _text = Color(0xFF17212A);
  static const Color _muted = Color(0xFF687780);
  static const Color _border = Color(0xFFE3EAE6);
  static const Color _danger = Color(0xFFC62828);

  late final DoctorsDepartmentsController _controller;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();

    _controller = DoctorsDepartmentsController(
      apiClient: widget.apiClient ?? AppServices.apiClient,
      authService: widget.authService ?? AppServices.authService,
    )..addListener(_onChanged);

    _searchController = TextEditingController();
    _controller.initialize();
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;

    if (_searchController.text != _controller.searchQuery) {
      _searchController.value = TextEditingValue(
        text: _controller.searchQuery,
        selection: TextSelection.collapsed(
          offset: _controller.searchQuery.length,
        ),
      );
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.isCheckingAuth) {
      return const Scaffold(
        backgroundColor: _background,
        body: Center(
          child: CircularProgressIndicator(color: _primary),
        ),
      );
    }

    if (!_controller.isAuthenticated) {
      return _buildSignedOut();
    }

    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: RefreshIndicator(
          color: _primary,
          onRefresh: _controller.refresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              _buildHeader(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
                  child: _buildBody(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: _background,
      surfaceTintColor: _background,
      toolbarHeight: 76,
      titleSpacing: 18,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Doctors & Departments',
            style: TextStyle(
              color: _text,
              fontSize: 21,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
          SizedBox(height: 3),
          Text(
            'Find the right care for you',
            style: TextStyle(
              color: _muted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: IconButton(
            tooltip: 'Refresh',
            onPressed: _controller.isLoading || _controller.isRefreshing
                ? null
                : _controller.refresh,
            icon: _controller.isRefreshing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _primary,
                    ),
                  )
                : const Icon(
                    Icons.refresh_rounded,
                    color: _text,
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    if (_controller.isLoading && !_controller.hasLoaded) {
      return _buildLoading();
    }

    if (!_controller.hasLoaded) {
      return _buildLoading();
    }

    if (_controller.hasError &&
        _controller.doctors.isEmpty &&
        _controller.departments.isEmpty) {
      return _buildError(
        _controller.errorMessage ??
            'Unable to load doctors and departments.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearch(),
        const SizedBox(height: 16),
        _buildQuickStats(),
        const SizedBox(height: 24),
        _buildDepartmentSection(),
        const SizedBox(height: 28),
        _buildDoctorSection(),
      ],
    );
  }

  Widget _buildSearch() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            blurRadius: 18,
            offset: Offset(0, 7),
            color: Color(0x0A000000),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        textInputAction: TextInputAction.search,
        onChanged: _controller.setSearchQuery,
        decoration: InputDecoration(
          hintText: 'Search doctors or departments',
          hintStyle: const TextStyle(
            color: _muted,
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: _primary,
          ),
          suffixIcon: _controller.searchQuery.isEmpty
              ? null
              : IconButton(
                  tooltip: 'Clear search',
                  onPressed: () {
                    _searchController.clear();
                    _controller.clearSearch();
                  },
                  icon: const Icon(
                    Icons.close_rounded,
                    color: _muted,
                  ),
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.medical_services_outlined,
            value: '${_controller.doctors.length}',
            label: 'Doctors',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.local_hospital_outlined,
            value: '${_controller.departments.length}',
            label: 'Departments',
          ),
        ),
      ],
    );
  }

  Widget _buildDepartmentSection() {
    final departments = _controller.filteredDepartments;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Departments',
          count: departments.length,
        ),
        const SizedBox(height: 12),
        if (_controller.hasDepartmentsError &&
            _controller.departments.isEmpty)
          _buildInlineError(
            _controller.departmentErrorMessage ??
                'Unable to load departments.',
          )
        else if (departments.isEmpty)
          _buildEmpty(
            icon: Icons.local_hospital_outlined,
            title: _controller.searchQuery.isEmpty
                ? 'No departments available'
                : 'No matching departments',
            message: _controller.searchQuery.isEmpty
                ? 'There are no departments available for your facility yet.'
                : 'Try another department name or clear the search.',
          )
        else
          SizedBox(
            height: 142,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: departments.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final department = departments[index];
                final selected =
                    _controller.selectedDepartmentId == department.id;

                return _DepartmentCard(
                  department: department,
                  selected: selected,
                  onTap: () {
                    if (selected) {
                      _controller.clearDepartmentFilter();
                    } else {
                      _controller.filterByDepartment(department);
                    }
                  },
                  onBook: () => widget.onBookAppointment?.call(
                    departmentId: department.id,
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildDoctorSection() {
    final doctors = _controller.filteredDoctors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Doctors',
                style: TextStyle(
                  color: _text,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            if (_controller.selectedDepartmentId != null)
              TextButton.icon(
                onPressed: _controller.clearDepartmentFilter,
                icon: const Icon(Icons.close_rounded, size: 16),
                label: const Text('Clear filter'),
                style: TextButton.styleFrom(
                  foregroundColor: _primary,
                  visualDensity: VisualDensity.compact,
                ),
              )
            else
              Text(
                '${doctors.length}',
                style: const TextStyle(
                  color: _muted,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (_controller.hasDoctorsError && _controller.doctors.isEmpty)
          _buildInlineError(
            _controller.doctorErrorMessage ?? 'Unable to load doctors.',
          )
        else if (doctors.isEmpty)
          _buildEmpty(
            icon: Icons.person_search_outlined,
            title: _controller.searchQuery.isEmpty &&
                    _controller.selectedDepartmentId == null
                ? 'No doctors available'
                : 'No matching doctors',
            message: _controller.searchQuery.isEmpty &&
                    _controller.selectedDepartmentId == null
                ? 'No doctor records are currently available.'
                : 'Try another search or choose a different department.',
          )
        else
          ...doctors.map(_buildDoctorCard),
      ],
    );
  }

  Widget _buildDoctorCard(HospitalDoctor doctor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
        boxShadow: const [
          BoxShadow(
            blurRadius: 18,
            offset: Offset(0, 7),
            color: Color(0x09000000),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _showDoctorDetails(doctor),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DoctorAvatar(name: doctor.displayName),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            doctor.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: _text,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        if (doctor.isActive)
                          const _ActiveBadge(),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      doctor.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (doctor.licenseNumber != null) ...[
                      const SizedBox(height: 7),
                      Text(
                        'License: ${doctor.licenseNumber}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: widget.onBookAppointment == null
                            ? () => _showDoctorDetails(doctor)
                            : () => widget.onBookAppointment?.call(
                                  doctorId: doctor.id,
                                ),
                        icon: const Icon(
                          Icons.calendar_month_outlined,
                          size: 17,
                        ),
                        label: const Text('Book appointment'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _primary,
                          side: const BorderSide(color: _primary),
                          minimumSize: const Size.fromHeight(42),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Column(
      children: List.generate(
        5,
        (index) => Container(
          height: index == 0 ? 80 : 132,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _border),
          ),
          child: const Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: _primary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildError(String message) {
    return _StateCard(
      icon: Icons.cloud_off_outlined,
      title: 'Unable to load data',
      message: message,
      actionLabel: 'Try again',
      onAction: _controller.load,
    );
  }

  Widget _buildInlineError(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2D3D3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: _danger,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: _text,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 38, color: _muted),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _text,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _muted,
              fontSize: 12,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignedOut() {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: _StateCard(
              icon: Icons.lock_outline_rounded,
              title: 'Sign in required',
              message:
                  'Please sign in to view the hospital doctors and departments.',
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showDoctorDetails(HospitalDoctor doctor) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _DoctorDetailsSheet(
          doctor: doctor,
          onBook: widget.onBookAppointment == null
              ? null
              : () {
                  Navigator.of(context).pop();
                  widget.onBookAppointment?.call(doctorId: doctor.id);
                },
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE3EAE6)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7EF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF009E49),
              size: 21,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF17212A),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF687780),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;

  const _SectionHeader({
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF17212A),
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(
          '$count',
          style: const TextStyle(
            color: Color(0xFF687780),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _DepartmentCard extends StatelessWidget {
  final HospitalDepartment department;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onBook;

  const _DepartmentCard({
    required this.department,
    required this.selected,
    required this.onTap,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 235,
      child: Material(
        color: selected ? const Color(0xFFEAF7EF) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: selected
                    ? const Color(0xFF009E49)
                    : const Color(0xFFE3EAE6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: selected
                            ? Colors.white
                            : const Color(0xFFEAF7EF),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(
                        Icons.local_hospital_outlined,
                        color: Color(0xFF009E49),
                        size: 20,
                      ),
                    ),
                    const Spacer(),
                    if (selected)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Color(0xFF009E49),
                        size: 20,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  department.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF17212A),
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  department.departmentType?.trim().isNotEmpty == true
                      ? department.departmentType!
                      : department.code,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF687780),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DoctorAvatar extends StatelessWidget {
  final String name;

  const _DoctorAvatar({required this.name});

  @override
  Widget build(BuildContext context) {
    final initials = _initials(name);

    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7EF),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            color: Color(0xFF007A38),
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _ActiveBadge extends StatelessWidget {
  const _ActiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7EF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Active',
        style: TextStyle(
          color: Color(0xFF007A38),
          fontSize: 9,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _DoctorDetailsSheet extends StatelessWidget {
  final HospitalDoctor doctor;
  final VoidCallback? onBook;

  const _DoctorDetailsSheet({
    required this.doctor,
    this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD7DFDB),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                _DoctorAvatar(name: doctor.displayName),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.displayName,
                        style: const TextStyle(
                          color: Color(0xFF17212A),
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        doctor.title,
                        style: const TextStyle(
                          color: Color(0xFF009E49),
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            if (doctor.licenseNumber != null)
              _DetailRow(
                icon: Icons.badge_outlined,
                label: 'License number',
                value: doctor.licenseNumber!,
              ),
            if (doctor.email != null)
              _DetailRow(
                icon: Icons.email_outlined,
                label: 'Email',
                value: doctor.email!,
              ),
            if (doctor.phone != null)
              _DetailRow(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: doctor.phone!,
              ),
            const SizedBox(height: 12),
            if (onBook != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onBook,
                  icon: const Icon(Icons.calendar_month_outlined),
                  label: const Text('Book appointment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF009E49),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 19,
            color: const Color(0xFF009E49),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF687780),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF17212A),
                    fontSize: 13,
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
}

class _StateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _StateCard({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE3EAE6)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7EF),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF009E49),
              size: 28,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF17212A),
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF687780),
              fontSize: 12,
              height: 1.5,
            ),
          ),
          if (onAction != null && actionLabel != null) ...[
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF009E49),
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                child: Text(actionLabel!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String _initials(String name) {
  final parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList();

  if (parts.isEmpty) return 'D';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();

  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}
