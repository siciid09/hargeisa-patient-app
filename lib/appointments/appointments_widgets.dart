import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

import 'appointments_models.dart';

class AppointmentHeader extends StatelessWidget {
  final VoidCallback? onSearch;

  const AppointmentHeader({
    super.key,
    this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Material(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            18,
            13,
            18,
            13,
          ),
          child: Row(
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
                      color: Colors.black.withValues(
                        alpha: 0.05,
                      ),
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
                      color: AppColors.primaryGreen,
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.appointments,
                  style: AppTextStyles.headingLarge,
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onSearch,
                  borderRadius: BorderRadius.circular(15),
                  child: Ink(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.search_rounded,
                      color: AppColors.darkGreen,
                      size: 21,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppointmentOverview extends StatelessWidget {
  final int upcoming;
  final int completed;
  final int cancelled;

  const AppointmentOverview({
    super.key,
    required this.upcoming,
    required this.completed,
    required this.cancelled,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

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
            child: _summary(
              value: '$upcoming',
              label: l10n.upcomingAppointments,
              icon: Icons.event_available_rounded,
              color: AppColors.primaryGreen,
              background: AppColors.lightGreen,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: _summary(
              value: '$completed',
              label: l10n.t(
                'appointments.completed',
                fallback: 'Completed',
              ),
              icon: Icons.task_alt_rounded,
              color: AppColors.info,
              background: AppColors.infoLight,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: _summary(
              value: '$cancelled',
              label: l10n.t(
                'appointments.cancelled',
                fallback: 'Cancelled',
              ),
              icon: Icons.event_busy_rounded,
              color: AppColors.emergencyRed,
              background: AppColors.lightRed,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summary({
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 20,
          ),
          const Spacer(),
          Text(
            value,
            style: AppTextStyles.displaySmall.copyWith(
              color: color,
              fontSize: 20,
              height: 1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.captionSmall,
          ),
        ],
      ),
    );
  }
}

class AppointmentTabs extends StatelessWidget {
  final TabController controller;

  const AppointmentTabs({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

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
          controller: controller,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: 0.05,
                ),
                blurRadius: 7,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          labelColor: AppColors.darkGreen,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: AppTextStyles.labelLarge.copyWith(
            fontSize: 10,
          ),
          unselectedLabelStyle:
              AppTextStyles.labelMedium.copyWith(
            fontSize: 10,
          ),
          tabs: [
            Tab(
              text: l10n.upcomingAppointments,
            ),
            Tab(
              text: l10n.pastAppointments,
            ),
            Tab(
              text: l10n.t(
                'appointments.cancelled',
                fallback: 'Cancelled',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final bool upcomingTab;
  final VoidCallback? onDetails;
  final VoidCallback? onReschedule;
  final VoidCallback? onCancel;

  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.upcomingTab,
    this.onDetails,
    this.onReschedule,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(
      appointment.status,
    );

    final l10n = context.l10n;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onDetails,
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
                      appointment.doctorImage,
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
                                      AppTextStyles.titleLarge,
                                ),
                              ),
                              const SizedBox(width: 6),
                              _statusBadge(
                                appointment.status,
                                statusColor,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            appointment.specialty,
                            style:
                                AppTextStyles.bodySmallSecondary,
                          ),
                          const SizedBox(height: 11),
                          _info(
                            Icons.calendar_today_outlined,
                            appointment.date,
                          ),
                          const SizedBox(height: 6),
                          _info(
                            Icons.access_time_rounded,
                            appointment.time,
                          ),
                          const SizedBox(height: 6),
                          _info(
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
                color: Colors.black.withValues(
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
                    _typeBadge(
                      appointment.type,
                    ),
                    const Spacer(),
                    if (upcomingTab &&
                        appointment.status !=
                            AppointmentStatus.cancelled) ...[
                      if (appointment.canCancel) ...[
                        _smallButton(
                          label: l10n.cancel,
                          onTap: onCancel,
                          filled: false,
                        ),
                        const SizedBox(width: 7),
                      ],
                      _smallButton(
                        label: l10n.details,
                        onTap: onDetails,
                        filled: true,
                      ),
                    ] else ...[
                      _smallButton(
                        label: l10n.viewDetails,
                        onTap: onDetails,
                        filled: false,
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

  Widget _doctorImage(String? url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: url != null && url.trim().isNotEmpty
          ? Image.network(
              url,
              width: 82,
              height: 102,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) =>
                  _placeholder(),
            )
          : _placeholder(),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 82,
      height: 102,
      color: AppColors.lightGreen,
      child: const Icon(
        Icons.person_rounded,
        color: AppColors.primaryGreen,
        size: 43,
      ),
    );
  }

  Widget _info(
    IconData icon,
    String value,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 13,
          color: AppColors.textSecondary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(
    AppointmentStatus status,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(
          alpha: 0.09,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        _localizedStatus(
          status,
        ),
        style: AppTextStyles.status.copyWith(
          color: color,
          fontSize: 7.5,
        ),
      ),
    );
  }

  String _localizedStatus(
    AppointmentStatus status,
  ) {
    switch (status) {
      case AppointmentStatus.confirmed:
        return _fallbackStatus(
          'appointments.confirmed',
          'Confirmed',
        );
      case AppointmentStatus.pending:
        return _fallbackStatus(
          'appointments.pending',
          'Pending',
        );
      case AppointmentStatus.completed:
        return _fallbackStatus(
          'appointments.completed',
          'Completed',
        );
      case AppointmentStatus.cancelled:
        return _fallbackStatus(
          'appointments.cancelled',
          'Cancelled',
        );
      case AppointmentStatus.rescheduled:
        return _fallbackStatus(
          'appointments.rescheduled',
          'Rescheduled',
        );
      case AppointmentStatus.noShow:
        return _fallbackStatus(
          'appointments.noShow',
          'No show',
        );
      case AppointmentStatus.unknown:
        return _fallbackStatus(
          'appointments.unknown',
          'Unknown',
        );
    }
  }

  String _fallbackStatus(
    String key,
    String fallback,
  ) {
    return fallback;
  }

  Widget _typeBadge(
    AppointmentType type,
  ) {
    return Builder(
      builder: (context) {
        final l10n = context.l10n;

        final label =
            type == AppointmentType.consultation
                ? l10n.consultation
                : l10n.followUp;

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
                color: AppColors.textSecondary,
                size: 12,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: AppTextStyles.captionSmall.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _smallButton({
    required String label,
    required VoidCallback? onTap,
    required bool filled,
  }) {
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
            color: filled
                ? AppColors.primaryGreen
                : const Color(0xFFF0F6F2),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color:
                  filled
                      ? Colors.white
                      : AppColors.darkGreen,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }

  Color _statusColor(
    AppointmentStatus status,
  ) {
    switch (status) {
      case AppointmentStatus.confirmed:
        return AppColors.primaryGreen;
      case AppointmentStatus.pending:
        return AppColors.warning;
      case AppointmentStatus.completed:
        return AppColors.info;
      case AppointmentStatus.cancelled:
        return AppColors.emergencyRed;
      case AppointmentStatus.rescheduled:
        return AppColors.purple;
      case AppointmentStatus.noShow:
        return AppColors.warning;
      case AppointmentStatus.unknown:
        return AppColors.textSecondary;
    }
  }
}

class AppointmentEmptyView
    extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onBook;

  const AppointmentEmptyView({
    super.key,
    required this.title,
    required this.message,
    this.onBook,
  });

  @override
  Widget build(
    BuildContext context,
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
                color: AppColors.lightGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                color: AppColors.primaryGreen,
                size: 43,
              ),
            ),
            const SizedBox(height: 17),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.headingMedium,
            ),
            const SizedBox(height: 7),
            Text(
              message,
              textAlign: TextAlign.center,
              style:
                  AppTextStyles.bodySmallSecondary,
            ),
            if (onBook != null) ...[
              const SizedBox(height: 17),
              SizedBox(
                width: 170,
                height: 45,
                child: ElevatedButton.icon(
                  onPressed: onBook,
                  icon: const Icon(
                    Icons.add_rounded,
                    size: 17,
                  ),
                  label: Text(
                    context.l10n.bookAppointment,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class BookingProgress
    extends StatelessWidget {
  final int step;

  const BookingProgress({
    super.key,
    required this.step,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    final labels = [
      l10n.chooseDepartment,
      l10n.chooseDoctor,
      l10n.chooseDate,
      l10n.appointmentDetails,
      l10n.confirm,
    ];

    final safeStep =
        step.clamp(
          0,
          labels.length - 1,
        );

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
          for (
            int i = 0;
            i < labels.length;
            i++
          ) ...[
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: 27,
                    height: 27,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i <= safeStep
                          ? AppColors.primaryGreen
                          : AppColors.backgroundMuted,
                      shape: BoxShape.circle,
                    ),
                    child: i < safeStep
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 15,
                          )
                        : Text(
                            '${i + 1}',
                            style: TextStyle(
                              color: i == safeStep
                                  ? Colors.white
                                  : AppColors.textSecondary,
                              fontSize: 8.5,
                              fontWeight:
                                  FontWeight.w800,
                            ),
                          ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: i == safeStep
                          ? AppColors.darkGreen
                          : AppColors.textSecondary,
                      fontSize: 6.8,
                      fontWeight: i == safeStep
                          ? FontWeight.w800
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (i < labels.length - 1)
              Container(
                width: 11,
                height: 1,
                margin: const EdgeInsets.only(
                  bottom: 17,
                ),
                color: i < safeStep
                    ? AppColors.primaryGreen
                    : AppColors.borderStrong,
              ),
          ],
        ],
      ),
    );
  }
}

class DepartmentSelection
    extends StatelessWidget {
  final List<AppointmentDepartmentOption>
      departments;
  final String? selectedId;
  final ValueChanged<
          AppointmentDepartmentOption>
      onSelected;

  const DepartmentSelection({
    super.key,
    required this.departments,
    this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView(
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        Text(
          context.l10n.chooseDepartment,
          style:
              AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 5),
        Text(
          context.l10n.t(
            'appointments.chooseDepartmentSubtitle',
            fallback:
                'Select the service you would like to visit.',
          ),
          style:
              AppTextStyles.bodySmallSecondary,
        ),
        const SizedBox(height: 17),
        ...departments.map(
          (department) {
            final selected =
                selectedId == department.id;

            return Padding(
              padding:
                  const EdgeInsets.only(
                bottom: 9,
              ),
              child: _selectionTile(
                title: department.name,
                subtitle:
                    department.description ??
                        context.l10n.t(
                          'appointments.availableDoctors',
                          fallback:
                              'View available doctors',
                        ),
                icon: department.icon,
                color: department.color,
                selected: selected,
                onTap: () =>
                    onSelected(
                  department,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _selectionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(20),
        child: Ink(
          padding:
              const EdgeInsets.all(13),
          decoration:
              BoxDecoration(
            color: selected
                ? color.withValues(
                    alpha: 0.07,
                  )
                : Colors.white,
            borderRadius:
                BorderRadius.circular(
              20,
            ),
            border: Border.all(
              color: selected
                  ? color
                  : AppColors.border,
              width:
                  selected ? 1.3 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 47,
                height: 47,
                decoration:
                    BoxDecoration(
                  color: color.withValues(
                    alpha: 0.09,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 23,
                ),
              ),
              const SizedBox(
                width: 11,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style:
                          AppTextStyles
                              .titleMedium,
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text(
                      subtitle,
                      style:
                          AppTextStyles
                              .bodySmallSecondary,
                    ),
                  ],
                ),
              ),
              _selectionIndicator(
                selected,
                color,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _selectionIndicator(
    bool selected,
    Color color,
  ) {
    return Container(
      width: 26,
      height: 26,
      decoration:
          BoxDecoration(
        color: selected
            ? color
            : AppColors
                .backgroundMuted,
        shape: BoxShape.circle,
      ),
      child: selected
          ? const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 15,
            )
          : null,
    );
  }
}

class DoctorSelection
    extends StatelessWidget {
  final List<AppointmentDoctorOption>
      doctors;
  final String? selectedId;
  final ValueChanged<
          AppointmentDoctorOption>
      onSelected;
  final bool loading;

  const DoctorSelection({
    super.key,
    required this.doctors,
    required this.selectedId,
    required this.onSelected,
    this.loading = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    if (loading) {
      return const Center(
        child:
            CircularProgressIndicator(
          color:
              AppColors.primaryGreen,
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        Text(
          context.l10n.chooseDoctor,
          style:
              AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 5),
        Text(
          context.l10n.t(
            'appointments.chooseDoctorSubtitle',
            fallback:
                'Select the doctor you prefer.',
          ),
          style:
              AppTextStyles.bodySmallSecondary,
        ),
        const SizedBox(height: 17),
        ...doctors.map(
          (doctor) {
            final selected =
                selectedId == doctor.id;

            return Padding(
              padding:
                  const EdgeInsets.only(
                bottom: 11,
              ),
              child: _doctor(
                context,
                doctor,
                selected,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _doctor(
    BuildContext context,
    AppointmentDoctorOption doctor,
    bool selected,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () =>
            onSelected(doctor),
        borderRadius:
            BorderRadius.circular(20),
        child: Ink(
          padding:
              const EdgeInsets.all(12),
          decoration:
              BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(20),
            border:
                Border.all(
              color: selected
                  ? AppColors.primaryGreen
                  : AppColors.border,
              width:
                  selected ? 1.3 : 1,
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius.circular(
                  17,
                ),
                child: doctor.imageUrl != null &&
                        doctor.imageUrl!
                            .trim()
                            .isNotEmpty
                    ? Image.network(
                        doctor.imageUrl!,
                        width: 66,
                        height: 78,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (
                          context,
                          error,
                          stackTrace,
                        ) =>
                                _placeholder(),
                      )
                    : _placeholder(),
              ),
              const SizedBox(
                width: 11,
              ),
              Expanded(
                child:
                    Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Text(
                      doctor.name,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style:
                          AppTextStyles.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      doctor.specialty,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style:
                          AppTextStyles
                              .bodySmallSecondary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      doctor.available
                          ? context.l10n.t(
                              'doctors.availableForConsultation',
                              fallback:
                                  'Available for consultation',
                            )
                          : context.l10n.t(
                              'common.unavailable',
                              fallback:
                                  'Unavailable',
                            ),
                      style:
                          AppTextStyles
                              .captionSmall
                              .copyWith(
                        color: doctor.available
                            ? AppColors
                                .primaryGreen
                            : AppColors
                                .textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 25,
                height: 25,
                decoration:
                    BoxDecoration(
                  color: selected
                      ? AppColors
                          .primaryGreen
                      : AppColors
                          .backgroundMuted,
                  shape:
                      BoxShape.circle,
                ),
                child: selected
                    ? const Icon(
                        Icons
                            .check_rounded,
                        color:
                            Colors.white,
                        size: 15,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 66,
      height: 78,
      color: AppColors.lightGreen,
      child: const Icon(
        Icons.person_rounded,
        color:
            AppColors.primaryGreen,
        size: 35,
      ),
    );
  }
}

class DateTimeSelection
    extends StatelessWidget {
  final DateTime? selectedDate;
  final String? selectedTime;
  final ValueChanged<DateTime>
      onDateSelected;
  final ValueChanged<String>
      onTimeSelected;
  final List<String> availableTimes;
  final bool loadingTimes;

  const DateTimeSelection({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.onDateSelected,
    required this.onTimeSelected,
    required this.availableTimes,
    this.loadingTimes = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        Text(
          l10n.chooseDate,
          style:
              AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 5),
        Text(
          l10n.t(
            'appointments.selectConvenientTime',
            fallback:
                'Select a convenient date and time.',
          ),
          style:
              AppTextStyles.bodySmallSecondary,
        ),
        const SizedBox(height: 18),
        Text(
          l10n.t(
            'common.date',
            fallback: 'Date',
          ),
          style:
              AppTextStyles.titleSmall,
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 92,
          child:
              ListView.separated(
            scrollDirection:
                Axis.horizontal,
            physics:
                const BouncingScrollPhysics(),
            itemCount: 14,
            separatorBuilder:
                (_, __) =>
                    const SizedBox(
              width: 8,
            ),
            itemBuilder:
                (
              context,
              index,
            ) {
              final date =
                  DateTime.now().add(
                Duration(
                  days: index + 1,
                ),
              );

              final selected =
                  selectedDate?.year ==
                          date.year &&
                      selectedDate?.month ==
                          date.month &&
                      selectedDate?.day ==
                          date.day;

              return Material(
                color:
                    Colors.transparent,
                child:
                    InkWell(
                  onTap: () =>
                      onDateSelected(
                    date,
                  ),
                  borderRadius:
                      BorderRadius
                          .circular(
                    17,
                  ),
                  child: Ink(
                    width: 70,
                    padding:
                        const EdgeInsets
                            .all(9),
                    decoration:
                        BoxDecoration(
                      color: selected
                          ? AppColors
                              .primaryGreen
                          : Colors.white,
                      borderRadius:
                          BorderRadius
                              .circular(
                        17,
                      ),
                      border:
                          Border.all(
                        color: selected
                            ? AppColors
                                .primaryGreen
                            : AppColors
                                .border,
                      ),
                    ),
                    child:
                        Column(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                      children: [
                        Text(
                          _weekday(
                            context,
                            date,
                          ),
                          style:
                              TextStyle(
                            color: selected
                                ? Colors
                                    .white70
                                : AppColors
                                    .textSecondary,
                            fontSize: 8,
                            fontWeight:
                                FontWeight
                                    .w700,
                          ),
                        ),
                        const SizedBox(
                            height: 6),
                        Text(
                          '${date.day}',
                          style:
                              TextStyle(
                            color: selected
                                ? Colors
                                    .white
                                : AppColors
                                    .textPrimary,
                            fontSize: 19,
                            fontWeight:
                                FontWeight
                                    .w900,
                          ),
                        ),
                        const SizedBox(
                            height: 2),
                        Text(
                          _month(
                            context,
                            date,
                          ),
                          style:
                              TextStyle(
                            color: selected
                                ? Colors
                                    .white70
                                : AppColors
                                    .textSecondary,
                            fontSize: 8,
                            fontWeight:
                                FontWeight
                                    .w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 23),
        Text(
          l10n.chooseTime,
          style:
              AppTextStyles.titleSmall,
        ),
        const SizedBox(height: 10),
        if (loadingTimes)
          const Padding(
            padding:
                EdgeInsets.all(20),
            child:
                Center(
              child:
                  CircularProgressIndicator(
                color:
                    AppColors.primaryGreen,
              ),
            ),
          )
        else if (availableTimes.isEmpty)
          Container(
            padding:
                const EdgeInsets.all(16),
            decoration:
                BoxDecoration(
              color:
                  AppColors
                      .backgroundSoft,
              borderRadius:
                  BorderRadius.circular(
                15,
              ),
            ),
            child:
                Text(
              l10n.t(
                'appointments.noAvailableTimes',
                fallback:
                    'No available times for this date.',
              ),
              style:
                  AppTextStyles
                      .bodySmallSecondary,
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                availableTimes.map(
              (time) {
                final selected =
                    selectedTime ==
                        time;

                return Material(
                  color:
                      Colors.transparent,
                  child:
                      InkWell(
                    onTap: () =>
                        onTimeSelected(
                      time,
                    ),
                    borderRadius:
                        BorderRadius
                            .circular(
                      13,
                    ),
                    child: Ink(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal:
                            13,
                        vertical: 10,
                      ),
                      decoration:
                          BoxDecoration(
                        color: selected
                            ? AppColors
                                .primaryGreen
                            : Colors.white,
                        borderRadius:
                            BorderRadius
                                .circular(
                          13,
                        ),
                        border:
                            Border.all(
                          color: selected
                              ? AppColors
                                  .primaryGreen
                              : AppColors
                                  .border,
                        ),
                      ),
                      child: Text(
                        time,
                        style:
                            TextStyle(
                          color: selected
                              ? Colors
                                  .white
                              : AppColors
                                  .textPrimary,
                          fontSize: 9,
                          fontWeight:
                              FontWeight
                                  .w800,
                        ),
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

  String _weekday(
    BuildContext context,
    DateTime date,
  ) {
    const keys = [
      'common.mon',
      'common.tue',
      'common.wed',
      'common.thu',
      'common.fri',
      'common.sat',
      'common.sun',
    ];

    const fallbacks = [
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun',
    ];

    return context.l10n.t(
      keys[date.weekday - 1],
      fallback:
          fallbacks[date.weekday - 1],
    );
  }

  String _month(
    BuildContext context,
    DateTime date,
  ) {
    const keys = [
      'common.jan',
      'common.feb',
      'common.mar',
      'common.apr',
      'common.may',
      'common.jun',
      'common.jul',
      'common.aug',
      'common.sep',
      'common.oct',
      'common.nov',
      'common.dec',
    ];

    const fallbacks = [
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

    return context.l10n.t(
      keys[date.month - 1],
      fallback:
          fallbacks[date.month - 1],
    );
  }
}

class AppointmentDetailsForm
    extends StatelessWidget {
  final AppointmentType type;
  final String reason;
  final ValueChanged<AppointmentType>
      onTypeChanged;
  final ValueChanged<String>
      onReasonChanged;

  const AppointmentDetailsForm({
    super.key,
    required this.type,
    required this.reason,
    required this.onTypeChanged,
    required this.onReasonChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView(
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        Text(
          context.l10n.appointmentDetails,
          style:
              AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 5),
        Text(
          context.l10n.t(
            'appointments.tellUsAboutVisit',
            fallback:
                'Tell us about your visit.',
          ),
          style:
              AppTextStyles.bodySmallSecondary,
        ),
        const SizedBox(height: 18),
        Text(
          context.l10n.appointmentType,
          style:
              AppTextStyles.titleSmall,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _typeChoice(
                context,
                AppointmentType
                    .consultation,
                Icons
                    .medical_services_outlined,
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: _typeChoice(
                context,
                AppointmentType
                    .followUp,
                Icons
                    .event_repeat_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 21),
        Text(
          context.l10n.reasonForVisit,
          style:
              AppTextStyles.titleSmall,
        ),
        const SizedBox(height: 9),
        TextFormField(
          initialValue: reason,
          maxLines: 5,
          onChanged: onReasonChanged,
          style:
              AppTextStyles.bodyMedium,
          cursorColor:
              AppColors.primaryGreen,
          decoration:
              InputDecoration(
            hintText:
                context.l10n.t(
              'appointments.appointmentReasonHint',
              fallback:
                  'Describe the reason for your visit...',
            ),
          ),
        ),
      ],
    );
  }

  Widget _typeChoice(
    BuildContext context,
    AppointmentType value,
    IconData icon,
  ) {
    final selected =
        type == value;

    final title =
        value ==
                AppointmentType
                    .consultation
            ? context.l10n.consultation
            : context.l10n.followUp;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () =>
            onTypeChanged(value),
        borderRadius:
            BorderRadius.circular(17),
        child: Ink(
          height: 92,
          padding:
              const EdgeInsets.all(11),
          decoration:
              BoxDecoration(
            color: selected
                ? AppColors.lightGreen
                : Colors.white,
            borderRadius:
                BorderRadius.circular(17),
            border:
                Border.all(
              color: selected
                  ? AppColors.primaryGreen
                  : AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: selected
                    ? AppColors.primaryGreen
                    : AppColors
                        .textSecondary,
                size: 23,
              ),
              const Spacer(),
              Text(
                title,
                style:
                    AppTextStyles.labelMedium.copyWith(
                  color: selected
                      ? AppColors.darkGreen
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppointmentConfirmation
    extends StatelessWidget {
  final AppointmentBookingData booking;

  const AppointmentConfirmation({
    super.key,
    required this.booking,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final date = booking.date;

    return ListView(
      padding: const EdgeInsets.all(18),
      physics:
          const BouncingScrollPhysics(),
      children: [
        Text(
          context.l10n.reviewAppointment,
          style:
              AppTextStyles.headingMedium,
        ),
        const SizedBox(height: 5),
        Text(
          context.l10n.t(
            'appointments.confirmReviewSubtitle',
            fallback:
                'Please confirm your information.',
          ),
          style:
              AppTextStyles.bodySmallSecondary,
        ),
        const SizedBox(height: 17),
        Container(
          padding:
              const EdgeInsets.all(15),
          decoration:
              BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(22),
            border:
                Border.all(
              color: AppColors.border,
            ),
          ),
          child:
              Column(
            children: [
              _row(
                context.l10n.chooseDepartment,
                booking.departmentName ?? '-',
              ),
              _divider(),
              _row(
                context.l10n.chooseDoctor,
                booking.doctorName ?? '-',
              ),
              _divider(),
              _row(
                context.l10n.t(
                  'common.date',
                  fallback: 'Date',
                ),
                date == null
                    ? '-'
                    : _date(
                        context,
                        date,
                      ),
              ),
              _divider(),
              _row(
                context.l10n.chooseTime,
                booking.time ?? '-',
              ),
              _divider(),
              _row(
                context.l10n.appointmentType,
                booking.type.displayValue,
              ),
              _divider(),
              _row(
                context.l10n.t(
                  'common.location',
                  fallback: 'Location',
                ),
                context.l10n.t(
                  'app.hospital',
                  fallback:
                      'Hargeisa Group Hospital',
                ),
              ),
            ],
          ),
        ),
        if (booking.reason
            .trim()
            .isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            padding:
                const EdgeInsets.all(14),
            decoration:
                BoxDecoration(
              color:
                  AppColors.lightGreen,
              borderRadius:
                  BorderRadius.circular(
                17,
              ),
            ),
            child:
                Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n
                      .reasonForVisit,
                  style:
                      AppTextStyles.captionSmall
                          .copyWith(
                    color: AppColors
                        .darkGreen,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  booking.reason.trim(),
                  style:
                      AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _row(
    String label,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child:
          Row(
        children: [
          Expanded(
            child: Text(
              label,
              style:
                  AppTextStyles
                      .bodySmallSecondary,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign:
                  TextAlign.end,
              style:
                  AppTextStyles
                      .bodySmall
                      .copyWith(
                fontWeight:
                    FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      color: Colors.black.withValues(
        alpha: 0.045,
      ),
    );
  }

  String _date(
    BuildContext context,
    DateTime date,
  ) {
    const keys = [
      'common.jan',
      'common.feb',
      'common.mar',
      'common.apr',
      'common.may',
      'common.jun',
      'common.jul',
      'common.aug',
      'common.sep',
      'common.oct',
      'common.nov',
      'common.dec',
    ];

    const fallbacks = [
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

    final month = context.l10n.t(
      keys[date.month - 1],
      fallback:
          fallbacks[date.month - 1],
    );

    return '${date.day} $month ${date.year}';
  }
}

class AppointmentAuthCard
    extends StatelessWidget {
  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  const AppointmentAuthCard({
    super.key,
    this.onLogin,
    this.onRegister,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        18,
        12,
        18,
        12,
      ),
      padding:
          const EdgeInsets.all(15),
      decoration:
          BoxDecoration(
        gradient:
            const LinearGradient(
          colors: [
            AppColors.darkGreen,
            AppColors.primaryGreen,
          ],
        ),
        borderRadius:
            BorderRadius.circular(21),
        boxShadow: [
          BoxShadow(
            color: AppColors
                .primaryGreen
                .withValues(
              alpha: 0.13,
            ),
            blurRadius: 20,
            offset:
                const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 23,
                backgroundColor:
                    Color(0x24FFFFFF),
                child: Icon(
                  Icons
                      .calendar_month_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Text(
                  l10n.t(
                    'appointments.manageYourAppointments',
                    fallback:
                        'Manage your appointments',
                  ),
                  style:
                      const TextStyle(
                    color:
                        Colors.white,
                    fontSize: 13,
                    fontWeight:
                        FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            l10n.t(
              'appointments.loginToManage',
              fallback:
                  'Sign in or create an account to book and manage your appointments.',
            ),
            style:
                const TextStyle(
              color: Colors.white70,
              fontSize: 9.5,
              height: 1.35,
            ),
          ),
          const SizedBox(
            height: 13,
          ),
          Row(
            children: [
              Expanded(
                child: _button(
                  label: l10n.signUp,
                  onTap: onRegister,
                  filled: true,
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: _button(
                  label: l10n.signIn,
                  onTap: onLogin,
                  filled: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _button({
    required String label,
    required VoidCallback? onTap,
    required bool filled,
  }) {
    return Material(
      color: filled
          ? Colors.white
          : Colors.white.withValues(
              alpha: 0.14,
            ),
      borderRadius:
          BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(13),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            vertical: 10,
          ),
          child: Center(
            child:
                Text(
              label,
              style:
                  TextStyle(
                color: filled
                    ? AppColors.darkGreen
                    : Colors.white,
                fontSize: 9.5,
                fontWeight:
                    FontWeight.w900,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppointmentSuccessDialog
    extends StatelessWidget {
  final Appointment? appointment;

  const AppointmentSuccessDialog({
    super.key,
    this.appointment,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AlertDialog(
      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
          25,
        ),
      ),
      content:
          Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration:
                const BoxDecoration(
              color:
                  AppColors.lightGreen,
              shape:
                  BoxShape.circle,
            ),
            child:
                const Icon(
              Icons.check_rounded,
              color:
                  AppColors.primaryGreen,
              size: 38,
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            context.l10n
                .appointmentRequested,
            textAlign:
                TextAlign.center,
            style:
                AppTextStyles
                    .headingMedium,
          ),
          const SizedBox(
            height: 7,
          ),
          Text(
            context.l10n.t(
              'appointments.appointmentSubmitted',
              fallback:
                  'Your appointment request has been submitted successfully.',
            ),
            textAlign:
                TextAlign.center,
            style:
                AppTextStyles
                    .bodySmallSecondary,
          ),
          if (appointment != null) ...[
            const SizedBox(
              height: 13,
            ),
            Container(
              width:
                  double.infinity,
              padding:
                  const EdgeInsets
                      .all(11),
              decoration:
                  BoxDecoration(
                color:
                    AppColors
                        .backgroundSoft,
                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
              ),
              child:
                  Column(
                children: [
                  Text(
                    appointment!
                        .doctorName,
                    style:
                        AppTextStyles
                            .titleSmall,
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    '${appointment!.date} • ${appointment!.time}',
                    style:
                        AppTextStyles
                            .captionMedium,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
      actions: [
        SizedBox(
          width:
              double.infinity,
          child:
              ElevatedButton(
            onPressed: () {
              Navigator.pop(
                context,
              );
            },
            child:
                Text(
              context.l10n.done,
            ),
          ),
        ),
      ],
    );
  }
}