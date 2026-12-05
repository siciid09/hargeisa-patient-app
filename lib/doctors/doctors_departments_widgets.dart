import 'package:flutter/material.dart';

import 'doctors_departments_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// DOCTORS & DEPARTMENTS — REUSABLE PRODUCTION WIDGETS
/// ============================================================
/// Presentation only. All data comes from the controller/models.
/// No fake clinical information is generated here.
/// ============================================================

class DoctorsDepartmentsUi {
  static const primary = Color(0xFF009E49);
  static const darkGreen = Color(0xFF007A38);
  static const lightGreen = Color(0xFFEAF7EF);
  static const background = Color(0xFFF7FAF8);
  static const text = Color(0xFF17212A);
  static const muted = Color(0xFF687780);
  static const border = Color(0xFFE3EAE6);
  static const danger = Color(0xFFC62828);
}

class DoctorsDepartmentsAppBar extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onRefresh;
  final bool isRefreshing;

  const DoctorsDepartmentsAppBar({
    super.key,
    this.title = 'Doctors & Departments',
    this.subtitle = 'Find the right care for you',
    this.onRefresh,
    this.isRefreshing = false,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      backgroundColor: DoctorsDepartmentsUi.background,
      surfaceTintColor: DoctorsDepartmentsUi.background,
      toolbarHeight: 76,
      titleSpacing: 18,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: DoctorsDepartmentsUi.text,
              fontSize: 21,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: const TextStyle(
              color: DoctorsDepartmentsUi.muted,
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
            onPressed: isRefreshing ? null : onRefresh,
            icon: isRefreshing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: DoctorsDepartmentsUi.primary,
                    ),
                  )
                : const Icon(
                    Icons.refresh_rounded,
                    color: DoctorsDepartmentsUi.text,
                  ),
          ),
        ),
      ],
    );
  }
}

class DoctorsDepartmentsSearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final String hintText;

  const DoctorsDepartmentsSearchField({
    super.key,
    required this.controller,
    this.onChanged,
    this.onClear,
    this.hintText = 'Search doctors or departments',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: DoctorsDepartmentsUi.border),
        boxShadow: const [
          BoxShadow(
            blurRadius: 18,
            offset: Offset(0, 7),
            color: Color(0x0A000000),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: DoctorsDepartmentsUi.muted,
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: DoctorsDepartmentsUi.primary,
          ),
          suffixIcon: controller.text.isEmpty
              ? null
              : IconButton(
                  tooltip: 'Clear search',
                  onPressed: onClear,
                  icon: const Icon(
                    Icons.close_rounded,
                    color: DoctorsDepartmentsUi.muted,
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
}

class DoctorsDepartmentsStatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const DoctorsDepartmentsStatCard({
    super.key,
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
        border: Border.all(color: DoctorsDepartmentsUi.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: DoctorsDepartmentsUi.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: DoctorsDepartmentsUi.primary,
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: DoctorsDepartmentsUi.text,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: DoctorsDepartmentsUi.muted,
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

class DoctorsDepartmentsSectionHeader extends StatelessWidget {
  final String title;
  final int count;

  const DoctorsDepartmentsSectionHeader({
    super.key,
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
              color: DoctorsDepartmentsUi.text,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(
          '$count',
          style: const TextStyle(
            color: DoctorsDepartmentsUi.primary,
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class HospitalDepartmentCard extends StatelessWidget {
  final HospitalDepartment department;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onBook;

  const HospitalDepartmentCard({
    super.key,
    required this.department,
    this.selected = false,
    this.onTap,
    this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? DoctorsDepartmentsUi.lightGreen
          : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          width: 185,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected
                  ? DoctorsDepartmentsUi.primary
                  : DoctorsDepartmentsUi.border,
              width: selected ? 1.4 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: DoctorsDepartmentsUi.lightGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.local_hospital_outlined,
                      color: DoctorsDepartmentsUi.primary,
                      size: 21,
                    ),
                  ),
                  const Spacer(),
                  if (selected)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: DoctorsDepartmentsUi.primary,
                      size: 20,
                    ),
                ],
              ),
              const Spacer(),
              Text(
                department.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: DoctorsDepartmentsUi.text,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                department.departmentType?.trim().isNotEmpty == true
                    ? department.departmentType!.trim()
                    : department.code.isNotEmpty
                        ? department.code
                        : 'Department',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: DoctorsDepartmentsUi.muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (onBook != null) ...[
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 34,
                  child: OutlinedButton(
                    onPressed: onBook,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: DoctorsDepartmentsUi.primary,
                      side: const BorderSide(
                        color: DoctorsDepartmentsUi.primary,
                      ),
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Book',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class HospitalDoctorCard extends StatelessWidget {
  final HospitalDoctor doctor;
  final VoidCallback? onTap;
  final VoidCallback? onBook;

  const HospitalDoctorCard({
    super.key,
    required this.doctor,
    this.onTap,
    this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DoctorsDepartmentsUi.border),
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
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HospitalDoctorAvatar(name: doctor.displayName),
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
                              color: DoctorsDepartmentsUi.text,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        if (doctor.isActive)
                          const DoctorsDepartmentsActiveBadge(),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      doctor.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: DoctorsDepartmentsUi.primary,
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
                          color: DoctorsDepartmentsUi.muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    if (onBook != null) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: onBook,
                          icon: const Icon(
                            Icons.calendar_month_outlined,
                            size: 17,
                          ),
                          label: const Text('Book appointment'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: DoctorsDepartmentsUi.primary,
                            side: const BorderSide(
                              color: DoctorsDepartmentsUi.primary,
                            ),
                            minimumSize: const Size.fromHeight(42),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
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
}

class HospitalDoctorAvatar extends StatelessWidget {
  final String name;
  final double size;

  const HospitalDoctorAvatar({
    super.key,
    required this.name,
    this.size = 58,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: DoctorsDepartmentsUi.lightGreen,
        shape: BoxShape.circle,
        border: Border.all(
          color: DoctorsDepartmentsUi.primary.withValues(alpha: 0.15),
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        _initials(name),
        style: const TextStyle(
          color: DoctorsDepartmentsUi.primary,
          fontSize: 16,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  static String _initials(String value) {
    final parts = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((item) => item.isNotEmpty)
        .toList();

    if (parts.isEmpty) return 'DR';
    if (parts.length == 1) {
      final text = parts.first;
      return text.length >= 2
          ? text.substring(0, 2).toUpperCase()
          : text.toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class DoctorsDepartmentsActiveBadge extends StatelessWidget {
  const DoctorsDepartmentsActiveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: DoctorsDepartmentsUi.lightGreen,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Active',
        style: TextStyle(
          color: DoctorsDepartmentsUi.primary,
          fontSize: 9,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class DoctorsDepartmentsDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const DoctorsDepartmentsDetailRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final visibleValue = value.trim().isEmpty ? 'Not provided' : value.trim();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: DoctorsDepartmentsUi.muted),
          const SizedBox(width: 10),
          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(
                color: DoctorsDepartmentsUi.muted,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              visibleValue,
              style: const TextStyle(
                color: DoctorsDepartmentsUi.text,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HospitalDoctorDetailsSheet extends StatelessWidget {
  final HospitalDoctor doctor;
  final VoidCallback? onBook;

  const HospitalDoctorDetailsSheet({
    super.key,
    required this.doctor,
    this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: DoctorsDepartmentsUi.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  HospitalDoctorAvatar(
                    name: doctor.displayName,
                    size: 68,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctor.displayName,
                          style: const TextStyle(
                            color: DoctorsDepartmentsUi.text,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          doctor.title,
                          style: const TextStyle(
                            color: DoctorsDepartmentsUi.primary,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(color: DoctorsDepartmentsUi.border),
              DoctorsDepartmentsDetailRow(
                icon: Icons.badge_outlined,
                label: 'Employee',
                value: doctor.employeeNumber ?? '',
              ),
              DoctorsDepartmentsDetailRow(
                icon: Icons.verified_outlined,
                label: 'License',
                value: doctor.licenseNumber ?? '',
              ),
              DoctorsDepartmentsDetailRow(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: doctor.phone ?? '',
              ),
              DoctorsDepartmentsDetailRow(
                icon: Icons.email_outlined,
                label: 'Email',
                value: doctor.email ?? '',
              ),
              DoctorsDepartmentsDetailRow(
                icon: Icons.circle_outlined,
                label: 'Status',
                value: doctor.employmentStatus,
              ),
              if (onBook != null) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onBook,
                    icon: const Icon(Icons.calendar_month_outlined),
                    label: const Text('Book appointment'),
                    style: FilledButton.styleFrom(
                      backgroundColor: DoctorsDepartmentsUi.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class DoctorsDepartmentsStateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const DoctorsDepartmentsStateCard({
    super.key,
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
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: DoctorsDepartmentsUi.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: DoctorsDepartmentsUi.muted),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: DoctorsDepartmentsUi.text,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: DoctorsDepartmentsUi.muted,
              fontSize: 12,
              height: 1.45,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onAction,
              style: OutlinedButton.styleFrom(
                foregroundColor: DoctorsDepartmentsUi.primary,
                side: const BorderSide(
                  color: DoctorsDepartmentsUi.primary,
                ),
              ),
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}

class DoctorsDepartmentsLoadingView extends StatelessWidget {
  final int itemCount;

  const DoctorsDepartmentsLoadingView({
    super.key,
    this.itemCount = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        itemCount,
        (index) => Container(
          height: index == 0 ? 80 : 132,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: DoctorsDepartmentsUi.border),
          ),
          child: const Center(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: DoctorsDepartmentsUi.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DoctorsDepartmentsEmptyView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const DoctorsDepartmentsEmptyView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return DoctorsDepartmentsStateCard(
      icon: icon,
      title: title,
      message: message,
    );
  }
}

class DoctorsDepartmentsInlineError extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const DoctorsDepartmentsInlineError({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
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
            color: DoctorsDepartmentsUi.danger,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: DoctorsDepartmentsUi.text,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (onRetry != null)
            IconButton(
              tooltip: 'Retry',
              onPressed: onRetry,
              icon: const Icon(
                Icons.refresh_rounded,
                color: DoctorsDepartmentsUi.primary,
              ),
            ),
        ],
      ),
    );
  }
}
