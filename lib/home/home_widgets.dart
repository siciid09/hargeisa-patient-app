import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'home_controller.dart';


class HomeHeader extends StatelessWidget {
  final String hospitalName;
  final String tagline;

  final VoidCallback? onSearch;
  final VoidCallback? onNotifications;

  final int notificationCount;

  const HomeHeader({
    super.key,
    required this.hospitalName,
    required this.tagline,
    this.onSearch,
    this.onNotifications,
    this.notificationCount = 0,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding:
            const EdgeInsets.fromLTRB(
          18,
          15,
          18,
          15,
        ),
        child: Row(
          children: [
            Container(
              width: 62,
              height: 62,
              padding:
                  const EdgeInsets.all(3),
              decoration:
                  BoxDecoration(
                color: AppColors.white,
                borderRadius:
                    BorderRadius.circular(
                  18,
                ),
                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withValues(
                      alpha: 0.045,
                    ),
                    blurRadius: 15,
                    offset:
                        const Offset(0, 5),
                  ),
                ],
              ),
              child: Image.asset(
                'asset/logo/image.png',
                fit: BoxFit.contain,
                errorBuilder:
                    (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const Icon(
                    Icons
                        .local_hospital_rounded,
                    color:
                        AppColors.primaryGreen,
                    size: 34,
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    _hospitalMainName(
                      hospitalName,
                    ),
                    style:
                        AppTextStyles
                            .brandNameRed,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    context.l10n.t('app.groupHospital', fallback: 'GROUP HOSPITAL'),
                    style:
                        AppTextStyles
                            .brandNameGreen,
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    tagline,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style:
                        AppTextStyles
                            .brandTagline,
                  ),
                ],
              ),
            ),

            _ActionButton(
              icon:
                  Icons.search_rounded,
              onTap: onSearch,
            ),

            const SizedBox(width: 9),

            Stack(
              clipBehavior:
                  Clip.none,
              children: [
                _ActionButton(
                  icon: Icons
                      .notifications_rounded,
                  onTap:
                      onNotifications,
                ),

                if (notificationCount >
                    0)
                  Positioned(
                    top: -4,
                    right: -4,
                    child:
                        Container(
                      width: 21,
                      height: 21,
                      alignment:
                          Alignment.center,
                      decoration:
                          const BoxDecoration(
                        color: AppColors
                            .emergencyRed,
                        shape:
                            BoxShape.circle,
                      ),
                      child: Text(
                        notificationCount >
                                99
                            ? '99+'
                            : '$notificationCount',
                        style:
                            const TextStyle(
                          color:
                              Colors.white,
                          fontSize: 8.5,
                          fontWeight:
                              FontWeight.w900,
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

  String _hospitalMainName(
    String name,
  ) {
    if (name
        .toLowerCase()
        .contains('hargeisa')) {
      return 'HARGEISA';
    }

    return name.toUpperCase();
  }
}


class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(17),
        child: Ink(
          width: 52,
          height: 52,
          decoration:
              BoxDecoration(
            color:
      AppColors.lightGreen,
            borderRadius:
                BorderRadius.circular(
              17,
            ),
          ),
          child: Icon(
            icon,
            color:
                AppColors.darkGreen,
            size: 25,
          ),
        ),
      ),
    );
  }
}


class HomeHero extends StatelessWidget {
  final String image;
  final String label;
  final String title;
  final String subtitle;

  final VoidCallback? onBookAppointment;

  const HomeHero({
    super.key,
    required this.image,
    required this.label,
    required this.title,
    required this.subtitle,
    this.onBookAppointment,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Container(
        height: 258,
        clipBehavior:
            Clip.antiAlias,
        decoration:
            BoxDecoration(
          borderRadius:
              BorderRadius.circular(
            25,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryGreen
                  .withValues(
                alpha: 0.16,
              ),
              blurRadius: 25,
              offset:
                  const Offset(0, 11),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder:
                    (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const DecoratedBox(
                    decoration:
                        BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          Color(0xFF006E35),
                          Color(0xFF33B56E),
                        ],
                        begin:
                            Alignment.topLeft,
                        end: Alignment
                            .bottomRight,
                      ),
                    ),
                  );
                },
              ),
            ),

            Positioned.fill(
              child: DecoratedBox(
                decoration:
                    BoxDecoration(
                  gradient:
                      LinearGradient(
                    begin:
                        Alignment.centerLeft,
                    end:
                        Alignment.centerRight,
                    colors: [
                      AppColors.darkGreen
                          .withValues(
                        alpha: 0.92,
                      ),
                      AppColors.primaryGreen
                          .withValues(
                        alpha: 0.60,
                      ),
                      Colors.transparent,
                    ],
                    stops: const [
                      0,
                      .58,
                      1,
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              top: 20,
              left: 20,
              right: 20,
              child: Text(
                label.toUpperCase(),
                maxLines: 1,
                overflow:
                    TextOverflow.ellipsis,
                style:
                    AppTextStyles.heroEyebrow,
              ),
            ),

            Positioned(
              left: 20,
              right: 20,
              top: 47,
              child: Text(
                title,
                style:
                    AppTextStyles.heroTitle,
              ),
            ),

            Positioned(
              left: 20,
              right: 20,
              top: 144,
              child: Text(
                subtitle,
                maxLines: 2,
                overflow:
                    TextOverflow.ellipsis,
                style:
                    AppTextStyles.heroSubtitle
                        .copyWith(
                  fontSize: 8.3,
                ),
              ),
            ),

            Positioned(
              left: 20,
              bottom: 31,
              child: Material(
                color:
                    Colors.transparent,
                child: InkWell(
                  onTap:
                      onBookAppointment,
                  borderRadius:
                      BorderRadius.circular(
                    17,
                  ),
                  child: Ink(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 17,
                      vertical: 11,
                    ),
                    decoration:
                        BoxDecoration(
                      color:
                          AppColors.primaryGreen,
                      borderRadius:
                          BorderRadius.circular(
                        17,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          context.l10n.bookAppointment,
                          style:
                              TextStyle(
                            color:
                                Colors.white,
                            fontSize: 11.5,
                            fontWeight:
                                FontWeight.w900,
                          ),
                        ),
                        SizedBox(
                          width: 9,
                        ),
                        Icon(
                          Icons
                              .arrow_forward_rounded,
                          color:
                              Colors.white,
                          size: 17,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              right: 13,
              bottom: 28,
              child: Container(
                padding:
                    const EdgeInsets
                        .symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration:
                    BoxDecoration(
                  color:
                      Colors.white.withValues(
                    alpha: 0.92,
                  ),
                  borderRadius:
                      BorderRadius.circular(
                    21,
                  ),
                ),
                child: Row(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.groups_rounded,
                      size: 15,
                      color:
                          AppColors.darkGreen,
                    ),
                    SizedBox(width: 6),
                    Text(
                      context.l10n.t('home.peopleCareCommunity', fallback: 'People  •  Care  •  Community'),
                      style:
                          TextStyle(
                        color:
                            AppColors.textPrimary,
                        fontSize: 8,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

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

  Widget _heroDot(
    bool active,
  ) {
    return Container(
      width: active ? 9 : 7,
      height: active ? 9 : 7,
      margin:
          const EdgeInsets.symmetric(
        horizontal: 3,
      ),
      decoration:
          BoxDecoration(
        color: active
            ? AppColors.primaryGreen
            : Colors.white.withValues(
                alpha: 0.72,
              ),
        shape: BoxShape.circle,
      ),
    );
  }
}


class HomeQuickActions
    extends StatelessWidget {
  final List<HomeQuickAction> actions;

  final void Function(
    HomeQuickAction action,
  )? onTap;

  const HomeQuickActions({
    super.key,
    required this.actions,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        22,
      ),
      child: Row(
        children: [
          for (
            int i = 0;
            i < actions.length && i < 4;
            i++
          ) ...[
            Expanded(
              child: _quickActionCard(
                actions[i],
              ),
            ),
            if (i !=
                actions.length - 1 &&
                i < 3)
              const SizedBox(
                width: 10,
              ),
          ],
        ],
      ),
    );
  }

  Widget _quickActionCard(
    HomeQuickAction action,
  ) {
    final color =
        action.type == 'emergency'
            ? AppColors.emergencyRed
            : AppColors.primaryGreen;

    final background =
        action.type == 'emergency'
            ? AppColors.lightRed
            : const Color(0xFFEAF7EF);

    return Material(
      color:
          Colors.transparent,
      child: InkWell(
        onTap: () {
          onTap?.call(action);
        },
        borderRadius:
            BorderRadius.circular(
          19,
        ),
        child: Ink(
          height: 121,
          decoration:
              BoxDecoration(
            color: background,
            borderRadius:
                BorderRadius.circular(
              19,
            ),
            border: Border.all(
              color: Colors.white,
              width: 1.2,
            ),
          ),
          child:
              Column(
            mainAxisAlignment:
                MainAxisAlignment
                    .center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration:
                    const BoxDecoration(
                  color:
                      Colors.white,
                  shape:
                      BoxShape.circle,
                ),
                child:
                    Icon(
                  _iconForAction(
                    action.type,
                    action.iconName,
                  ),
                  color:
                      color,
                  size: 25,
                ),
              ),
              const SizedBox(
                height: 9,
              ),
              Text(
                action.title,
                textAlign:
                    TextAlign.center,
                style:
                    AppTextStyles
                        .labelLarge
                        .copyWith(
                  fontSize: 10.5,
                  color:
                      AppColors.textPrimary,
                  height: 1.08,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForAction(
    String type,
    String icon,
  ) {
    switch (type) {
      case 'appointment':
        return Icons
            .calendar_month_rounded;

      case 'doctors':
        return Icons
            .person_search_rounded;

      case 'departments':
        return Icons
            .local_hospital_rounded;

      case 'emergency':
        return Icons
            .emergency_rounded;

      default:
        return Icons
            .medical_services_rounded;
    }
  }
}


class UpcomingAppointmentCard
    extends StatelessWidget {
  final HomeAppointment? appointment;

  final VoidCallback? onViewAll;
  final VoidCallback? onDetails;

  const UpcomingAppointmentCard({
    super.key,
    required this.appointment,
    this.onViewAll,
    this.onDetails,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        24,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title:
                context.l10n.homeUpcomingAppointment,
            action:
                context.l10n.viewAll,
            onAction:
                onViewAll,
          ),
          const SizedBox(
            height: 11,
          ),
          if (appointment == null)
            _noAppointmentCard(context)
       else
  _appointmentCard(context),
        ],
      ),
    );
  }

  Widget _appointmentCard(BuildContext context) {
    final item = appointment!;

    return Container(
      padding:
          const EdgeInsets.all(12),
      decoration:
          _cardDecoration(),
      child: Row(
        children: [
          ClipRRect(
            borderRadius:
                BorderRadius.circular(
              18,
            ),
            child: item.doctorImage !=
                    null
                ? Image.network(
                    item.doctorImage!,
                    width: 79,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (
                      context,
                      error,
                      stackTrace,
                    ) =>
                            _doctorPlaceholder(),
                  )
                : _doctorPlaceholder(),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  item.doctorName,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style:
                      AppTextStyles
                          .titleLarge,
                ),
                const SizedBox(
                    height: 4),
                Text(
                  item.specialty,
                  style:
                      AppTextStyles
                          .bodySmallSecondary,
                ),
                const SizedBox(
                    height: 11),
                _info(
                  Icons
                      .calendar_today_outlined,
                  item.date,
                ),
                const SizedBox(
                    height: 7),
                _info(
                  Icons
                      .access_time_rounded,
                  item.time,
                ),
                const SizedBox(
                    height: 7),
                _info(
                  Icons
                      .location_on_outlined,
                  item.location,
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
                    const EdgeInsets
                        .symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration:
                    BoxDecoration(
                  color: AppColors
                      .successLight,
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
                child: Text(
                  item.status,
                  style:
                      AppTextStyles
                          .status
                          .copyWith(
                    color: AppColors
                        .primaryGreen,
                  ),
                ),
              ),
              const SizedBox(
                height: 22,
              ),
              InkWell(
                onTap: onDetails,
                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
                child: Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration:
                      BoxDecoration(
                    color: AppColors
                        .lightGreen,
                    borderRadius:
                        BorderRadius.circular(
                      12,
                    ),
                  ),
                  child: Text(
                    context.l10n.viewDetails,
                    style:
                        TextStyle(
                      color:
                          AppColors.darkGreen,
                      fontSize: 8.5,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _doctorPlaceholder() {
    return Container(
      width: 79,
      height: 96,
      color:
AppColors.lightGreen,
      child: const Icon(
        Icons.person_rounded,
        size: 45,
        color:
            AppColors.primaryGreen,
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
          color:
              AppColors.textSecondary,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            value,
            maxLines: 1,
            overflow:
                TextOverflow.ellipsis,
            style:
                AppTextStyles
                    .bodySmall
                    .copyWith(
              fontSize: 9.5,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _noAppointmentCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(16),
      decoration:
          _cardDecoration(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor:
      AppColors.lightGreen,
            child: Icon(
              Icons
                  .calendar_month_rounded,
              color:
                  AppColors.primaryGreen,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.t('appointments.noUpcoming', fallback: context.l10n.t('appointments.noUpcoming', fallback: 'No upcoming appointment')),
                  style:
                      AppTextStyles
                          .titleSmall,
                ),
                SizedBox(height: 4),
                Text(
                  context.l10n.t('appointments.bookWhenReady', fallback: context.l10n.t('appointments.bookWhenReady', fallback: 'Book an appointment when you are ready.')),
                  style:
                      AppTextStyles
                          .bodySmallSecondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color:
          AppColors.white,
      borderRadius:
          BorderRadius.circular(
        20,
      ),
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
          offset:
              const Offset(0, 7),
        ),
      ],
    );
  }
}


class HomeDepartmentsSection
    extends StatelessWidget {
  final List<HomeDepartment>
      departments;

  final VoidCallback? onSeeAll;

  final void Function(
    HomeDepartment department,
  )? onDepartmentTap;

  const HomeDepartmentsSection({
    super.key,
    required this.departments,
    this.onSeeAll,
    this.onDepartmentTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 25,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets
                    .symmetric(
              horizontal: 18,
            ),
            child: _SectionHeader(
              title:
                  context.l10n.homeOurDepartments,
              action:
                  context.l10n.seeAll,
              onAction:
                  onSeeAll,
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          if (departments.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.035),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: const BoxDecoration(
                        color: AppColors.lightGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.local_hospital_rounded,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        context.l10n.t(
                          'departments.noDepartments',
                          fallback: 'No departments available.',
                        ),
                        style: AppTextStyles.bodySmallSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SizedBox(
              height: 126,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: departments.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  if (index == departments.length) {
                    return _moreCard(context);
                  }

                  return _departmentCard(departments[index]);
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _departmentCard(
    HomeDepartment department,
  ) {
    return Material(
      color:
          Colors.transparent,
      child: InkWell(
        onTap: () =>
            onDepartmentTap?.call(
          department,
        ),
        borderRadius:
            BorderRadius.circular(
          20,
        ),
        child: Ink(
          width: 101,
          padding:
              const EdgeInsets
                  .symmetric(
            horizontal: 8,
            vertical: 12,
          ),
          decoration:
              BoxDecoration(
            color:
                AppColors.white,
            borderRadius:
                BorderRadius.circular(
              20,
            ),
            border: Border.all(
              color: Colors.black
                  .withValues(
                alpha: 0.035,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.black.withValues(
                  alpha: 0.025,
                ),
                blurRadius: 15,
                offset:
                    const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment
                    .center,
            children: [
              Container(
                width: 51,
                height: 51,
                decoration:
                    BoxDecoration(
                  color: department
                      .color
                      .withValues(
                    alpha: 0.08,
                  ),
                  shape:
                      BoxShape.circle,
                ),
                child: Icon(
                  _departmentIcon(
                    department.iconName,
                  ),
                  size: 31,
                  color:
                      department.color,
                ),
              ),
              const SizedBox(
                  height: 9),
              Text(
                department.title,
                textAlign:
                    TextAlign.center,
                maxLines: 2,
                style:
                    AppTextStyles
                        .labelMedium
                        .copyWith(
                  fontSize: 9.5,
                  height: 1.12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _moreCard(BuildContext context) {
    return Material(
      color:
          Colors.transparent,
      child: InkWell(
        onTap: onSeeAll,
        borderRadius:
            BorderRadius.circular(
          20,
        ),
        child: Ink(
          width: 106,
          padding:
              const EdgeInsets.all(10),
          decoration:
              BoxDecoration(
            color:
                const Color(0xFFF3F8F5),
            borderRadius:
                BorderRadius.circular(
              20,
            ),
            border: Border.all(
              color: AppColors
                  .primaryGreen
                  .withValues(
                alpha: 0.08,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment
                    .center,
            children: [
              Container(
                width: 51,
                height: 51,
                decoration:
                    const BoxDecoration(
                  color:
                      Colors.white,
                  shape:
                      BoxShape.circle,
                ),
                child:
                    const Icon(
                  Icons
                      .arrow_forward_rounded,
                  color:
                      AppColors.primaryGreen,
                  size: 25,
                ),
              ),
              const SizedBox(
                height: 9,
              ),
          
               Text(
              '${context.l10n.t("common.more", fallback: "More")}\n${context.l10n.departments}',
                textAlign:
                    TextAlign.center,
                style:
                    TextStyle(
                  color:
                      AppColors.textPrimary,
                  fontSize: 9.5,
                  height: 1.12,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _departmentIcon(
    String value,
  ) {
    switch (value) {
      case 'child':
        return Icons
            .child_friendly_rounded;
      case 'maternity':
        return Icons
            .pregnant_woman_rounded;
      case 'surgery':
        return Icons
            .content_cut_rounded;
      case 'radiology':
        return Icons
            .image_rounded;
      case 'cardiology':
        return Icons
            .favorite_rounded;
      case 'dental':
        return Icons
            .medical_services_rounded;
      default:
        return Icons
            .medical_services_rounded;
    }
  }
}


class HomeEmergencyBanner
    extends StatelessWidget {
  final String title;
  final String subtitle;
  final String phone;
  final VoidCallback? onCall;
  final VoidCallback? onDetails;

  final String image;

  const HomeEmergencyBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.phone,
    this.onCall,
    this.onDetails,
    required this.image,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        26,
      ),
      child: Container(
        height: 145,
        padding:
            const EdgeInsets.fromLTRB(
          17,
          17,
          10,
          12,
        ),
        clipBehavior:
            Clip.antiAlias,
        decoration:
            BoxDecoration(
          borderRadius:
              BorderRadius.circular(
            24,
          ),
          color:
              AppColors.lightRed,
          border: Border.all(
            color: AppColors
                .emergencyRed
                .withValues(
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
                    CrossAxisAlignment
                        .start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 47,
                        height: 47,
                        decoration:
                            BoxDecoration(
                          color: Colors
                              .white
                              .withValues(
                            alpha: 0.65,
                          ),
                          shape:
                              BoxShape.circle,
                        ),
                        child:
                            const Icon(
                          Icons
                              .emergency_rounded,
                          color:
                              AppColors
                                  .emergencyRed,
                          size: 30,
                        ),
                      ),
                      const SizedBox(
                          width: 10),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 2,
                          style:
                              AppTextStyles
                                  .headingMedium
                                  .copyWith(
                            color: AppColors
                                .emergencyRed,
                            fontSize: 18,
                            height: 1.05,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                      height: 5),
                  Padding(
                    padding:
                        const EdgeInsets
                            .only(
                      left: 57,
                    ),
                    child: Text(
                      subtitle,
                      style:
                          AppTextStyles
                              .bodySmallSecondary,
                    ),
                  ),
                  const Spacer(),
                  Material(
                    color:
                        Colors.transparent,
                    child: InkWell(
                      onTap:
                          onCall,
                      borderRadius:
                          BorderRadius
                              .circular(
                        14,
                      ),
                      child: Ink(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 17,
                          vertical: 10,
                        ),
                        decoration:
                            BoxDecoration(
                          color: AppColors
                              .emergencyRed,
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                        ),
                        child:
                            Row(
                          mainAxisSize:
                              MainAxisSize
                                  .min,
                          children: [
                            Icon(
                              Icons
                                  .call_rounded,
                              color: Colors
                                  .white,
                              size: 16,
                            ),
                            SizedBox(
                              width: 7,
                            ),
                            Text(
                              context.l10n.callEmergency,
                              style:
                                  TextStyle(
                                color: Colors
                                    .white,
                                fontSize:
                                    10.5,
                                fontWeight:
                                    FontWeight
                                        .w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 4,
              child: Image.network(
                image,
                fit: BoxFit.contain,
                errorBuilder:
                    (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const Icon(
                    Icons
                        .local_shipping_rounded,
                    color:
                        AppColors
                            .emergencyRed,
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
}


class HomeNewsSection
    extends StatelessWidget {
  final List<HomeNews> news;

  final VoidCallback? onSeeAll;

  final void Function(
    HomeNews item,
  )? onItemTap;

  const HomeNewsSection({
    super.key,
    required this.news,
    this.onSeeAll,
    this.onItemTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 27,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,
        children: [
          Padding(
            padding:
                const EdgeInsets
                    .symmetric(
              horizontal: 18,
            ),
            child: _SectionHeader(
              title:
                  context.l10n.homeHealthInsights,
              action: context.l10n.seeAll,
              onAction:
                  onSeeAll,
            ),
          ),
          const SizedBox(
            height: 11,
          ),
          SizedBox(
            height: 145,
            child:
                ListView.separated(
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 18,
              ),
              scrollDirection:
                  Axis.horizontal,
              physics:
                  const BouncingScrollPhysics(),
              itemCount:
                  news.length,
              separatorBuilder:
                  (_, __) =>
                      const SizedBox(
                width: 11,
              ),
              itemBuilder:
                  (
                context,
                index,
              ) {
                final item =
                    news[index];

                return _newsCard(
                  item,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _newsCard(
    HomeNews item,
  ) {
    return Material(
      color:
          Colors.transparent,
      child: InkWell(
        onTap: () =>
            onItemTap?.call(
          item,
        ),
        borderRadius:
            BorderRadius.circular(
          20,
        ),
        child: Ink(
          width: 290,
          decoration:
              BoxDecoration(
            color:
                AppColors.white,
            borderRadius:
                BorderRadius.circular(
              20,
            ),
            border: Border.all(
              color: Colors.black
                  .withValues(
                alpha: 0.035,
              ),
            ),
          ),
          child:
              Row(
            children: [
              SizedBox(
                width: 108,
                height:
                    double.infinity,
                child:
                    item.image !=
                            null
                        ? Image.network(
                            item.image!,
                            fit:
                                BoxFit.cover,
                            errorBuilder:
                                (
                              context,
                              error,
                              stackTrace,
                            ) =>
                                    _newsPlaceholder(),
                          )
                        : _newsPlaceholder(),
              ),
              Expanded(
                child:
                    Padding(
                  padding:
                      const EdgeInsets
                          .fromLTRB(
                    11,
                    10,
                    10,
                    9,
                  ),
                  child:
                      Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Container(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal:
                              8,
                          vertical:
                              4,
                        ),
                        decoration:
                            BoxDecoration(
                          color: AppColors
                              .successLight,
                          borderRadius:
                              BorderRadius
                                  .circular(
                            15,
                          ),
                        ),
                        child:
                            Text(
                          item.category,
                          style:
                              AppTextStyles
                                  .captionSmall
                                  .copyWith(
                            color: AppColors
                                .primaryGreen,
                            fontSize: 8,
                            fontWeight:
                                FontWeight
                                    .w800,
                          ),
                        ),
                      ),
                      const SizedBox(
                          height: 7),
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow:
                            TextOverflow
                                .ellipsis,
                        style:
                            AppTextStyles
                                .titleSmall
                                .copyWith(
                          fontSize:
                              11.5,
                          height:
                              1.1,
                        ),
                      ),
                      const SizedBox(
                          height: 5),
                      Expanded(
                        child:
                            Text(
                          item
                              .description,
                          maxLines: 2,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                          style:
                              AppTextStyles
                                  .bodySmallSecondary,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons
                                .calendar_today_outlined,
                            size: 12,
                            color: AppColors
                                .textSecondary,
                          ),
                          const SizedBox(
                              width: 5),
                          Text(
                            item.date,
                            style:
                                AppTextStyles
                                    .captionMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _newsPlaceholder() {
    return Container(
      color:
AppColors.lightGreen,
      child:
          const Icon(
        Icons.article_rounded,
        color:
            AppColors.primaryGreen,
        size: 35,
      ),
    );
  }
}


class HomeHealthSection
    extends StatelessWidget {
  final VoidCallback? onViewAll;

  final VoidCallback? onRecords;
  final VoidCallback? onResults;
  final VoidCallback? onPrescriptions;
  final VoidCallback? onBilling;

  const HomeHealthSection({
    super.key,
    this.onViewAll,
    this.onRecords,
    this.onResults,
    this.onPrescriptions,
    this.onBilling,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;
    final items = [
      _HealthHomeItem(
        icon:
            Icons.description_rounded,
        title:
            context.l10n.medicalRecords,
        color:
            AppColors.primaryGreen,
        onTap:
            onRecords,
      ),
      _HealthHomeItem(
        icon:
            Icons.science_rounded,
        title:
            context.l10n.labResults,
        color:
            AppColors.info,
        onTap:
            onResults,
      ),
      _HealthHomeItem(
        icon:
            Icons.medication_rounded,
        title:
            context.l10n.medications,
        color:
            AppColors.purple,
        onTap:
            onPrescriptions,
      ),
      _HealthHomeItem(
        icon:
            Icons.credit_card_rounded,
        title:
            context.l10n.t('billing.payments', fallback: l10n.t('billing.payments', fallback: 'Bills & Payments')),
        color:
            AppColors.warning,
        onTap:
            onBilling,
      ),
    ];

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child:
          Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,
        children: [
          _SectionHeader(
            title:
                context.l10n.homeHealthAtAGlance,
            action:
                context.l10n.viewAll,
            onAction:
                onViewAll,
          ),
          const SizedBox(
              height: 4),
          Text(
            context.l10n.t('health.secureAccess', fallback: 'Access your medical information securely.'),
            style:
                AppTextStyles
                    .bodySmallSecondary,
          ),
          const SizedBox(
              height: 11),
          SizedBox(
            height: 105,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 112,
                  child: _healthCard(items[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _healthCard(
    _HealthHomeItem item,
  ) {
    return Material(
      color:
          Colors.transparent,
      child: InkWell(
        onTap:
            item.onTap,
        borderRadius:
            BorderRadius.circular(
          18,
        ),
        child: Ink(
          height: 105,
          padding:
              const EdgeInsets.all(
            11,
          ),
          decoration:
              BoxDecoration(
            color:
                AppColors.white,
            borderRadius:
                BorderRadius.circular(
              18,
            ),
            border: Border.all(
              color: Colors.black
                  .withValues(
                alpha: 0.035,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.black.withValues(
                  alpha: 0.025,
                ),
                blurRadius: 16,
                offset:
                    const Offset(0, 6),
              ),
            ],
          ),
          child:
              Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,
            children: [
              Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                children: [
                  Icon(
                    item.icon,
                    color:
                        item.color,
                    size: 25,
                  ),
                  const Icon(
                    Icons
                        .chevron_right_rounded,
                    color:
                        AppColors
                            .textSecondary,
                    size: 18,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                item.title,
                maxLines: 2,
                style:
                    AppTextStyles
                        .labelMedium
                        .copyWith(
                  fontSize: 9.5,
                  height:
                      1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HealthHomeItem {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback? onTap;

  const _HealthHomeItem({
    required this.icon,
    required this.title,
    required this.color,
    this.onTap,
  });
}


class HomeAuthCard
    extends StatelessWidget {
  final String? patientName;

  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  const HomeAuthCard({
    super.key,
    this.patientName,
    this.onLogin,
    this.onRegister,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final loggedIn =
        patientName != null &&
            patientName!.trim().isNotEmpty;

    if (loggedIn) {
      return _loggedInCard(context);
    }

    return _guestCard(context);
  }

  Widget _guestCard(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        18,
        25,
        18,
        0,
      ),
      padding:
          const EdgeInsets.all(
        17,
      ),
      decoration:
          BoxDecoration(
        gradient:
            const LinearGradient(
          begin:
              Alignment.topLeft,
          end:
              Alignment.bottomRight,
          colors: [
            AppColors.darkGreen,
            AppColors.primaryGreen,
          ],
        ),
        borderRadius:
            BorderRadius.circular(
          23,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors
                .primaryGreen
                .withValues(
              alpha: 0.15,
            ),
            blurRadius: 22,
            offset:
                const Offset(0, 9),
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
                width: 48,
                height: 48,
                decoration:
                    BoxDecoration(
                  color: Colors.white
                      .withValues(
                    alpha: 0.14,
                  ),
                  shape:
                      BoxShape.circle,
                ),
                child:
                    const Icon(
                  Icons
                      .person_add_alt_1_rounded,
                  color:
                      Colors.white,
                  size: 24,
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
                      context.l10n.t('home.yourCareAllInOnePlace', fallback: 'Your care, all in one place'),
                      style:
                          TextStyle(
                        color:
                            Colors.white,
                        fontSize:
                            14,
                        fontWeight:
                            FontWeight.w900,
                      ),
                    ),
                    SizedBox(
                        height: 4),
                    Text(
                      context.l10n.t('home.createAccountDescription', fallback: 'Create an account to manage appointments and access your health information.'),
                      style:
                          TextStyle(
                        color:
                            Colors.white70,
                        fontSize:
                            9.5,
                        height:
                            1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(
              height: 15),

          Row(
            children: [
              Expanded(
                child:
                    Material(
                  color:
                      Colors.white,
                  borderRadius:
                      BorderRadius
                          .circular(
                    13,
                  ),
                  child:
                      InkWell(
                    onTap:
                        onRegister,
                    borderRadius:
                        BorderRadius
                            .circular(
                      13,
                    ),
                    child:
                        Padding(
                      padding:
                          EdgeInsets
                              .symmetric(
                        vertical:
                            11,
                      ),
                      child:
                          Center(
                        child:
                            Text(
                          context.l10n.createAccount,
                          style:
                              TextStyle(
                            color:
                                AppColors
                                    .darkGreen,
                            fontSize:
                                9.5,
                            fontWeight:
                                FontWeight
                                    .w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                  width: 8),
              Expanded(
                child:
                    Material(
                  color:
                      Colors.white
                          .withValues(
                    alpha: 0.14,
                  ),
                  borderRadius:
                      BorderRadius
                          .circular(
                    13,
                  ),
                  child:
                      InkWell(
                    onTap:
                        onLogin,
                    borderRadius:
                        BorderRadius
                            .circular(
                      13,
                    ),
                    child:
                        Padding(
                      padding:
                          EdgeInsets
                              .symmetric(
                        vertical:
                            11,
                      ),
                      child:
                          Center(
                        child:
                            Text(
                          context.l10n.signIn,
                          style:
                              TextStyle(
                            color:
                                Colors
                                    .white,
                            fontSize:
                                9.5,
                            fontWeight:
                                FontWeight
                                    .w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _loggedInCard(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        18,
        25,
        18,
        0,
      ),
      padding:
          const EdgeInsets.all(
        15,
      ),
      decoration:
          BoxDecoration(
        color:
            AppColors.white,
        borderRadius:
            BorderRadius.circular(
          21,
        ),
        border: Border.all(
          color: AppColors
              .borderGreen,
        ),
      ),
      child:
          Row(
        children: [
          Container(
            width: 47,
            height: 47,
            decoration:
                const BoxDecoration(
              color:
        AppColors.lightGreen,
              shape:
                  BoxShape.circle,
            ),
            child:
                const Icon(
              Icons
                  .verified_rounded,
              color:
                  AppColors
                      .primaryGreen,
              size: 24,
            ),
          ),
          const SizedBox(
              width: 11),
          Expanded(
            child:
                Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  context.l10n.welcomeBack,
                  style:
                      AppTextStyles
                          .captionSmall,
                ),
                const SizedBox(
                    height: 3),
                Text(
                  patientName ??
                      '',
                  maxLines: 1,
                  overflow:
                      TextOverflow
                          .ellipsis,
                  style:
                      AppTextStyles
                          .titleMedium,
                ),
              ],
            ),
          ),
          const Icon(
            Icons
                .arrow_forward_ios_rounded,
            color:
                AppColors
                    .textSecondary,
            size: 14,
          ),
        ],
      ),
    );
  }
}


class _SectionHeader
    extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback? onAction;

  const _SectionHeader({
    required this.title,
    required this.action,
    this.onAction,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style:
                AppTextStyles
                    .headingMedium,
          ),
        ),
        if (action.isNotEmpty)
          InkWell(
            onTap:
                onAction,
            borderRadius:
                BorderRadius.circular(
              8,
            ),
            child:
                Padding(
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 4,
                vertical: 5,
              ),
              child:
                  Row(
                children: [
                  Text(
                    action,
                    style:
                        AppTextStyles
                            .labelMedium
                            .copyWith(
                      color: AppColors
                          .primaryGreen,
                    ),
                  ),
                  const SizedBox(
                      width: 3),
                  const Icon(
                    Icons
                        .arrow_forward_rounded,
                    color: AppColors
                        .primaryGreen,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
