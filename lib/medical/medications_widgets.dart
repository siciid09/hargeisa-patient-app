import 'package:flutter/material.dart';

import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

import 'medications_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// MEDICATIONS WIDGETS — PRODUCTION
/// ============================================================
///
/// Presentation-only widgets for the Medications feature.
///
/// These widgets:
///
/// • Never create medication records.
/// • Never use fake clinical data.
/// • Display missing values as unavailable rather than guessing.
/// • Work with real HealthMedication data.
/// • Support responsive layouts.
/// • Support loading, error, empty, current and history states.
/// ============================================================


// ============================================================
// MEDICATION SESSION LOADING
// ============================================================

class MedicationSessionLoading
    extends StatelessWidget {
  const MedicationSessionLoading({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Scaffold(
      backgroundColor:
          AppColors.background,
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}


// ============================================================
// SIGNED OUT
// ============================================================

class MedicationSignedOutView
    extends StatelessWidget {
  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  const MedicationSignedOutView({
    super.key,
    this.onLogin,
    this.onRegister,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          'Medications',
        ),
      ),
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(24),
          child: _MedicationStateCard(
            icon:
                Icons.lock_outline_rounded,
            title:
                'Sign in to view your medications',
            message:
                'Your prescriptions and medication information are available after you sign in.',
            primaryLabel:
                'Sign In',
            onPrimary:
                onLogin,
            secondaryLabel:
                onRegister == null
                    ? null
                    : 'Create Account',
            onSecondary:
                onRegister,
          ),
        ),
      ),
    );
  }
}


// ============================================================
// LOADING
// ============================================================

class MedicationLoadingView
    extends StatelessWidget {
  const MedicationLoadingView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.background,
      appBar:
          const MedicationAppBar(
        title: 'Medications',
      ),
      body: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}


// ============================================================
// ERROR
// ============================================================

class MedicationErrorView
    extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const MedicationErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.background,
      appBar:
          const MedicationAppBar(
        title: 'Medications',
      ),
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(24),
          child: _MedicationStateCard(
            icon:
                Icons.error_outline_rounded,
            title:
                'Unable to load medications',
            message:
                message,
            primaryLabel:
                'Try Again',
            onPrimary:
                onRetry,
          ),
        ),
      ),
    );
  }
}


// ============================================================
// EMPTY
// ============================================================

class MedicationEmptyView
    extends StatelessWidget {
  final VoidCallback? onRefresh;

  const MedicationEmptyView({
    super.key,
    this.onRefresh,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          AppColors.background,
      appBar:
          const MedicationAppBar(
        title: 'Medications',
      ),
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(24),
          child: _MedicationStateCard(
            icon:
                Icons.medication_outlined,
            title:
                'No medications recorded',
            message:
                'There are no medication prescriptions recorded in your medical record.',
            primaryLabel:
                onRefresh == null
                    ? null
                    : 'Refresh',
            onPrimary:
                onRefresh,
          ),
        ),
      ),
    );
  }
}


// ============================================================
// APP BAR
// ============================================================

class MedicationAppBar
    extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onRefresh;
  final VoidCallback? onSearch;

  const MedicationAppBar({
    super.key,
    this.title = 'Medications',
    this.onBack,
    this.onRefresh,
    this.onSearch,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(72);

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBar(
      automaticallyImplyLeading:
          onBack != null,
      leading: onBack == null
          ? null
          : IconButton(
              icon: const Icon(
                Icons.arrow_back_rounded,
              ),
              onPressed: onBack,
            ),
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor:
          Colors.white,
      foregroundColor:
          Colors.black87,
      surfaceTintColor:
          Colors.white,
      toolbarHeight: 72,
      titleSpacing:
          onBack == null ? 20 : 0,
      title: Text(
        title,
        style:
            AppTextStyles.titleMedium.copyWith(
          fontWeight:
              FontWeight.w800,
        ),
      ),
      actions: [
        if (onSearch != null)
          IconButton(
            tooltip: 'Search',
            onPressed: onSearch,
            icon: const Icon(
              Icons.search_rounded,
            ),
          ),
        if (onRefresh != null)
          IconButton(
            tooltip: 'Refresh',
            onPressed: onRefresh,
            icon: const Icon(
              Icons.refresh_rounded,
            ),
          ),
        const SizedBox(width: 8),
      ],
    );
  }
}


// ============================================================
// OVERVIEW
// ============================================================

class MedicationOverview
    extends StatelessWidget {
  final int active;
  final int previous;
  final int total;
  final int asNeeded;
  final int withRefills;

  const MedicationOverview({
    super.key,
    required this.active,
    required this.previous,
    required this.total,
    required this.asNeeded,
    required this.withRefills,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        16,
        12,
        16,
        8,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Medication Overview',
            style:
                AppTextStyles.titleSmall.copyWith(
              fontWeight:
                  FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder:
                (
              context,
              constraints,
            ) {
              final compact =
                  constraints.maxWidth <
                      520;

              if (compact) {
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child:
                              _OverviewMetric(
                            icon:
                                Icons.medication_rounded,
                            label:
                                'Current',
                            value:
                                active.toString(),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child:
                              _OverviewMetric(
                            icon:
                                Icons.history_rounded,
                            label:
                                'Previous',
                            value:
                                previous.toString(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child:
                              _OverviewMetric(
                            icon:
                                Icons.medication_liquid_rounded,
                            label:
                                'As needed',
                            value:
                                asNeeded.toString(),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child:
                              _OverviewMetric(
                            icon:
                                Icons.replay_rounded,
                            label:
                                'Refills',
                            value:
                                withRefills.toString(),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(
                    child:
                        _OverviewMetric(
                      icon:
                          Icons.medication_rounded,
                      label:
                          'Current',
                      value:
                          active.toString(),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child:
                        _OverviewMetric(
                      icon:
                          Icons.history_rounded,
                      label:
                          'Previous',
                      value:
                          previous.toString(),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child:
                        _OverviewMetric(
                      icon:
                          Icons.medication_liquid_rounded,
                      label:
                          'As needed',
                      value:
                          asNeeded.toString(),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child:
                        _OverviewMetric(
                      icon:
                          Icons.replay_rounded,
                      label:
                          'Refills',
                      value:
                          withRefills.toString(),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}


// ============================================================
// REFRESHING INDICATOR
// ============================================================

class MedicationRefreshingIndicator
    extends StatelessWidget {
  const MedicationRefreshingIndicator({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Padding(
      padding:
          EdgeInsets.fromLTRB(
        16,
        4,
        16,
        8,
      ),
      child: LinearProgressIndicator(
        minHeight: 2,
      ),
    );
  }
}


// ============================================================
// INLINE ERROR
// ============================================================

class MedicationInlineError
    extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const MedicationInlineError({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        16,
        8,
        16,
        8,
      ),
      padding:
          const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            AppColors.lightRed,
        borderRadius:
            BorderRadius.circular(16),
        border: Border.all(
          color:
              AppColors.emergencyRed
                  .withOpacity(.12),
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color:
                AppColors.emergencyRed,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style:
                  AppTextStyles.bodySmall.copyWith(
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
          if (onRetry != null)
            TextButton(
              onPressed:
                  onRetry,
              child:
                  const Text(
                'Retry',
              ),
            ),
        ],
      ),
    );
  }
}


// ============================================================
// SECTION HEADER
// ============================================================

class MedicationSectionHeader
    extends StatelessWidget {
  final String title;
  final String? subtitle;
  final int? count;

  const MedicationSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.count,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        16,
        18,
        16,
        10,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      AppTextStyles.titleSmall.copyWith(
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
                if (subtitle !=
                        null &&
                    subtitle!
                        .trim()
                        .isNotEmpty) ...[
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    subtitle!,
                    style:
                        AppTextStyles.captionSmall,
                  ),
                ],
              ],
            ),
          ),
          if (count != null)
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color:
                    AppColors.lightGreen,
                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),
              child: Text(
                count.toString(),
                style:
                    AppTextStyles.captionSmall.copyWith(
                  color:
                      AppColors.primaryGreen,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),
            ),
        ],
      ),
    );
  }
}


// ============================================================
// MEDICATION CARD
// ============================================================

class MedicationCard
    extends StatelessWidget {
  final HealthMedication medication;
  final VoidCallback? onTap;

  const MedicationCard({
    super.key,
    required this.medication,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final view =
        medication.viewModel;

    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        16,
        5,
        16,
        7,
      ),
      child: Material(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(22),
        child: InkWell(
          borderRadius:
              BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    _MedicationIcon(
                      active:
                          view.isCurrent,
                    ),
                    const SizedBox(
                      width: 13,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            view.name,
                            maxLines: 2,
                            overflow:
                                TextOverflow.ellipsis,
                            style:
                                AppTextStyles.titleSmall.copyWith(
                              fontWeight:
                                  FontWeight.w800,
                            ),
                          ),
                          if (view
                              .displayStrength
                              .isNotEmpty) ...[
                            const SizedBox(
                              height: 3,
                            ),
                            Text(
                              view.displayStrength,
                              style:
                                  AppTextStyles.bodySmall.copyWith(
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ],
                          if (view
                              .subtitle
                              .isNotEmpty) ...[
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              view.subtitle,
                              style:
                                  AppTextStyles.captionSmall,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    _StatusBadge(
                      label:
                          view.statusLabel,
                      active:
                          view.isCurrent,
                    ),
                  ],
                ),

                const SizedBox(
                  height: 15,
                ),

                if (view
                    .displayDirections
                    .isNotEmpty)
                  _MedicationInfoRow(
                    icon:
                        Icons.schedule_rounded,
                    label:
                        'Directions',
                    value:
                        view.displayDirections,
                  ),

                if (view
                    .displayDirections
                    .isNotEmpty)
                  const SizedBox(
                    height: 8,
                  ),

                _buildSecondaryInfo(
                  view,
                ),

                if (view.asNeeded) ...[
                  const SizedBox(
                    height: 11,
                  ),
                  _PrnBanner(
                    reason:
                        view.asNeededReason,
                  ),
                ],

                if (view
                    .hasInstructions) ...[
                  const SizedBox(
                    height: 11,
                  ),
                  _InstructionPreview(
                    text:
                        view.instructions!,
                  ),
                ],

                const SizedBox(
                  height: 12,
                ),

                Row(
                  children: [
                    if (view
                        .hasRefills)
                      Expanded(
                        child:
                            _SmallMeta(
                          icon:
                              Icons.replay_rounded,
                          text:
                              '${view.refillsAllowed} refill${view.refillsAllowed == 1 ? '' : 's'}',
                        ),
                      ),
                    if (view
                        .hasRefills)
                      const SizedBox(
                        width: 8,
                      ),
                    Expanded(
                      child:
                          _SmallMeta(
                        icon:
                            Icons.arrow_forward_ios_rounded,
                        text:
                            'View details',
                        alignEnd:
                            true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryInfo(
    MedicationViewModel view,
  ) {
    final values =
        <String>[];

    if (view.startAt != null) {
      values.add(
        'Started ${_formatDate(view.startAt!)}',
      );
    }

    if (view.durationDays !=
        null) {
      values.add(
        '${view.durationDays} day${view.durationDays == 1 ? '' : 's'}',
      );
    }

    if (view.quantityPrescribed !=
        null) {
      values.add(
        'Qty ${_formatNumber(view.quantityPrescribed!)}',
      );
    }

    if (values.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children:
          values.map(
        (value) {
          return _MetaChip(
            text: value,
          );
        },
      ).toList(),
    );
  }
}


// ============================================================
// HISTORY CARD
// ============================================================

class MedicationHistoryCard
    extends StatelessWidget {
  final HealthMedication medication;
  final VoidCallback? onTap;

  const MedicationHistoryCard({
    super.key,
    required this.medication,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final view =
        medication.viewModel;

    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        16,
        5,
        16,
        7,
      ),
      child: Material(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
        child: InkWell(
          borderRadius:
              BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.all(15),
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                _MedicationIcon(
                  active: false,
                  small: true,
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        view.name,
                        maxLines: 2,
                        overflow:
                            TextOverflow.ellipsis,
                        style:
                            AppTextStyles.bodyLarge.copyWith(
                          fontWeight:
                              FontWeight.w800,
                        ),
                      ),
                      if (view
                          .displayStrength
                          .isNotEmpty) ...[
                        const SizedBox(
                          height: 3,
                        ),
                        Text(
                          view.displayStrength,
                          style:
                              AppTextStyles.captionSmall.copyWith(
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(
                        height: 7,
                      ),
                      Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: [
                          _StatusBadge(
                            label:
                                view.statusLabel,
                            active: false,
                          ),
                          if (view
                                  .discontinuedAt !=
                              null)
                            _MetaChip(
                              text:
                                  'Ended ${_formatDate(view.discontinuedAt!)}',
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: 6,
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color:
                      Colors.black38,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// ============================================================
// NO CURRENT MEDICATION
// ============================================================

class MedicationNoCurrentMedicationCard
    extends StatelessWidget {
  const MedicationNoCurrentMedicationCard({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        16,
        6,
        16,
        10,
      ),
      padding:
          const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color:
                  AppColors.lightGreen,
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.medication_outlined,
              color:
                  AppColors.primaryGreen,
            ),
          ),
          const SizedBox(
            width: 13,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'No current medications',
                  style:
                      AppTextStyles.bodyLarge.copyWith(
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                Text(
                  'No active medication prescriptions are currently recorded.',
                  style:
                      AppTextStyles.captionSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// SAFETY NOTICE
// ============================================================

class MedicationSafetyNotice
    extends StatelessWidget {
  const MedicationSafetyNotice({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        16,
        18,
        16,
        24,
      ),
      padding:
          const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            AppColors.lightGreen,
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.health_and_safety_outlined,
            color:
                AppColors.primaryGreen,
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
                  'Medication safety',
                  style:
                      AppTextStyles.bodyLarge.copyWith(
                    color:
                        AppColors.primaryGreen,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Take medicines only according to the instructions provided by your healthcare professional. Do not change or stop a prescribed medicine without professional advice.',
                  style:
                      AppTextStyles.captionSmall.copyWith(
                    height: 1.45,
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


// ============================================================
// DETAILS SHEET
// ============================================================

class MedicationDetailsSheet
    extends StatelessWidget {
  final HealthMedication medication;

  const MedicationDetailsSheet({
    super.key,
    required this.medication,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final view =
        medication.viewModel;

    return SafeArea(
      child: SingleChildScrollView(
        padding:
            const EdgeInsets.fromLTRB(
          20,
          10,
          20,
          28,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color:
                      Colors.black12,
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 22,
            ),

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                _MedicationIcon(
                  active:
                      view.isCurrent,
                ),
                const SizedBox(
                  width: 13,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        view.name,
                        style:
                            AppTextStyles.titleMedium.copyWith(
                          fontWeight:
                              FontWeight.w800,
                        ),
                      ),
                      if (view
                          .displayStrength
                          .isNotEmpty) ...[
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          view.displayStrength,
                          style:
                              AppTextStyles.bodyMedium.copyWith(
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(
                        height: 8,
                      ),
                      _StatusBadge(
                        label:
                            view.statusLabel,
                        active:
                            view.isCurrent,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 22,
            ),

            if (view
                .displayDirections
                .isNotEmpty)
              _DetailBlock(
                title:
                    'Directions',
                icon:
                    Icons.schedule_rounded,
                child:
                    Text(
                  view.displayDirections,
                  style:
                      AppTextStyles.bodyMedium.copyWith(
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
              ),

            _buildPrescriptionSection(
              view,
            ),

            _buildScheduleSection(
              view,
            ),

            _buildInstructionsSection(
              view,
            ),

            _buildReasonSection(
              view,
            ),

            _buildRefillSection(
              view,
            ),

            _buildClinicalMetadata(
              view,
            ),

            const SizedBox(
              height: 12,
            ),

            const MedicationSafetyNotice(),
          ],
        ),
      ),
    );
  }

  Widget _buildPrescriptionSection(
    MedicationViewModel view,
  ) {
    final items =
        <Widget>[];

    if (view.prescriptionNumber !=
            null &&
        view
            .prescriptionNumber!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.receipt_long_outlined,
          label:
              'Prescription',
          value:
              view.prescriptionNumber!,
        ),
      );
    }

    if (view.intent != null &&
        view.intent!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.assignment_outlined,
          label:
              'Intent',
          value:
              view.intent!,
        ),
      );
    }

    if (view.priority != null &&
        view.priority!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.priority_high_rounded,
          label:
              'Priority',
          value:
              view.priority!,
        ),
      );
    }

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return _DetailBlock(
      title:
          'Prescription',
      icon:
          Icons.description_outlined,
      child:
          Column(
        children:
            items,
      ),
    );
  }

  Widget _buildScheduleSection(
    MedicationViewModel view,
  ) {
    final items =
        <Widget>[];

    if (view.startAt !=
        null) {
      items.add(
        _DetailRow(
          icon:
              Icons.play_circle_outline_rounded,
          label:
              'Start date',
          value:
              _formatDateTime(
            view.startAt!,
          ),
        ),
      );
    }

    if (view.endAt !=
        null) {
      items.add(
        _DetailRow(
          icon:
              Icons.event_outlined,
          label:
              'End date',
          value:
              _formatDateTime(
            view.endAt!,
          ),
        ),
      );
    }

    if (view.authoredAt !=
        null) {
      items.add(
        _DetailRow(
          icon:
              Icons.edit_calendar_outlined,
          label:
              'Prescribed',
          value:
              _formatDateTime(
            view.authoredAt!,
          ),
        ),
      );
    }

    if (view.durationDays !=
        null) {
      items.add(
        _DetailRow(
          icon:
              Icons.timelapse_rounded,
          label:
              'Duration',
          value:
              '${view.durationDays} day${view.durationDays == 1 ? '' : 's'}',
        ),
      );
    }

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return _DetailBlock(
      title:
          'Schedule',
      icon:
          Icons.calendar_month_outlined,
      child:
          Column(
        children:
            items,
      ),
    );
  }

  Widget _buildInstructionsSection(
    MedicationViewModel view,
  ) {
    if (!view.hasInstructions) {
      return const SizedBox.shrink();
    }

    return _DetailBlock(
      title:
          'Instructions',
      icon:
          Icons.info_outline_rounded,
      child:
          Text(
        view.instructions!,
        style:
            AppTextStyles.bodyMedium.copyWith(
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildReasonSection(
    MedicationViewModel view,
  ) {
    if (!view.hasReason &&
        !view.asNeeded) {
      return const SizedBox.shrink();
    }

    return _DetailBlock(
      title:
          view.asNeeded
              ? 'As needed'
              : 'Reason',
      icon:
          view.asNeeded
              ? Icons.medication_liquid_outlined
              : Icons.help_outline_rounded,
      child:
          Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          if (view.hasReason)
            Text(
              view.reason!,
              style:
                  AppTextStyles.bodyMedium.copyWith(
                height: 1.5,
              ),
            ),
          if (view.asNeeded &&
              view
                      .asNeededReason !=
                  null &&
              view
                  .asNeededReason!
                  .trim()
                  .isNotEmpty) ...[
            if (view.hasReason)
              const SizedBox(
                height: 8,
              ),
            Text(
              view.asNeededReason!,
              style:
                  AppTextStyles.bodyMedium.copyWith(
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRefillSection(
    MedicationViewModel view,
  ) {
    final hasRefill =
        view.refillsAllowed !=
            null;

    final hasQuantity =
        view.quantityPrescribed !=
            null;

    if (!hasRefill &&
        !hasQuantity) {
      return const SizedBox.shrink();
    }

    return _DetailBlock(
      title:
          'Prescription quantity',
      icon:
          Icons.inventory_2_outlined,
      child:
          Column(
        children: [
          if (hasQuantity)
            _DetailRow(
              icon:
                  Icons.numbers_rounded,
              label:
                  'Quantity prescribed',
              value:
                  _formatNumber(
                view.quantityPrescribed!,
              ),
            ),
          if (hasRefill)
            _DetailRow(
              icon:
                  Icons.replay_rounded,
              label:
                  'Refills allowed',
              value:
                  '${view.refillsAllowed}',
            ),
        ],
      ),
    );
  }

  Widget _buildClinicalMetadata(
    MedicationViewModel view,
  ) {
    final items =
        <Widget>[];

    if (view.genericName !=
            null &&
        view.genericName!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.science_outlined,
          label:
              'Generic name',
          value:
              view.genericName!,
        ),
      );
    }

    if (view.brandName !=
            null &&
        view.brandName!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.business_outlined,
          label:
              'Brand name',
          value:
              view.brandName!,
        ),
      );
    }

    if (view.dosageForm !=
            null &&
        view.dosageForm!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.medication_outlined,
          label:
              'Dosage form',
          value:
              view.dosageForm!,
        ),
      );
    }

    if (view.route !=
            null &&
        view.route!
            .trim()
            .isNotEmpty) {
      items.add(
        _DetailRow(
          icon:
              Icons.route_outlined,
          label:
              'Route',
          value:
              view.route!,
        ),
      );
    }

    if (view.frequencyPerDay !=
        null) {
      items.add(
        _DetailRow(
          icon:
              Icons.repeat_rounded,
          label:
              'Frequency per day',
          value:
              _formatNumber(
            view.frequencyPerDay!,
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return _DetailBlock(
      title:
          'Medication details',
      icon:
          Icons.medical_information_outlined,
      child:
          Column(
        children:
            items,
      ),
    );
  }
}


// ============================================================
// SMALL SUPPORT WIDGETS
// ============================================================

class _OverviewMetric
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _OverviewMetric({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color:
                  AppColors.lightGreen,
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color:
                  AppColors.primaryGreen,
              size: 19,
            ),
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style:
                      AppTextStyles.titleSmall.copyWith(
                    fontWeight:
                        FontWeight.w900,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style:
                      AppTextStyles.captionSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _MedicationIcon
    extends StatelessWidget {
  final bool active;
  final bool small;

  const _MedicationIcon({
    required this.active,
    this.small = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final size =
        small ? 44.0 : 52.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color:
            active
                ? AppColors.lightGreen
                : Colors.grey.shade100,
        borderRadius:
            BorderRadius.circular(
          small ? 13 : 16,
        ),
      ),
      child: Icon(
        Icons.medication_rounded,
        size:
            small ? 21 : 25,
        color:
            active
                ? AppColors.primaryGreen
                : Colors.black45,
      ),
    );
  }
}


class _StatusBadge
    extends StatelessWidget {
  final String label;
  final bool active;

  const _StatusBadge({
    required this.label,
    required this.active,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color:
            active
                ? AppColors.lightGreen
                : Colors.grey.shade100,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style:
            AppTextStyles.captionSmall.copyWith(
          color:
              active
                  ? AppColors.primaryGreen
                  : Colors.black54,
          fontWeight:
              FontWeight.w800,
        ),
      ),
    );
  }
}


class _MedicationInfoRow
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MedicationInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color:
            AppColors.backgroundSoft,
        borderRadius:
            BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color:
                AppColors.primaryGreen,
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style:
                      AppTextStyles.captionSmall,
                ),
                const SizedBox(
                  height: 2,
                ),
                Text(
                  value,
                  style:
                      AppTextStyles.bodySmall.copyWith(
                    fontWeight:
                        FontWeight.w700,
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


class _MetaChip
    extends StatelessWidget {
  final String text;

  const _MetaChip({
    required this.text,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color:
            AppColors.backgroundSoft,
        borderRadius:
            BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style:
            AppTextStyles.captionSmall.copyWith(
          fontWeight:
              FontWeight.w600,
        ),
      ),
    );
  }
}


class _SmallMeta
    extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool alignEnd;

  const _SmallMeta({
    required this.icon,
    required this.text,
    this.alignEnd = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment:
          alignEnd
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 14,
          color:
              AppColors.primaryGreen,
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          text,
          style:
              AppTextStyles.captionSmall.copyWith(
            color:
                alignEnd
                    ? AppColors.primaryGreen
                    : null,
            fontWeight:
                FontWeight.w700,
          ),
        ),
      ],
    );
  }
}


class _PrnBanner
    extends StatelessWidget {
  final String? reason;

  const _PrnBanner({
    this.reason,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final hasReason =
        reason != null &&
        reason!
            .trim()
            .isNotEmpty;

    return Container(
      padding:
          const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color:
            Colors.orange.withOpacity(.08),
        borderRadius:
            BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 18,
            color:
                Colors.orange,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Text(
              hasReason
                  ? 'As needed: ${reason!.trim()}'
                  : 'This medication is prescribed to be used as needed.',
              style:
                  AppTextStyles.captionSmall.copyWith(
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _InstructionPreview
    extends StatelessWidget {
  final String text;

  const _InstructionPreview({
    required this.text,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color:
            AppColors.backgroundSoft,
        borderRadius:
            BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.notes_rounded,
            size: 18,
            color:
                AppColors.primaryGreen,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Text(
              text,
              maxLines: 3,
              overflow:
                  TextOverflow.ellipsis,
              style:
                  AppTextStyles.captionSmall.copyWith(
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _DetailBlock
    extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _DetailBlock({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width:
          double.infinity,
      margin:
          const EdgeInsets.only(
        top: 14,
      ),
      padding:
          const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 19,
                color:
                    AppColors.primaryGreen,
              ),
              const SizedBox(
                width: 8,
              ),
              Text(
                title,
                style:
                    AppTextStyles.bodyLarge.copyWith(
                  fontWeight:
                      FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          child,
        ],
      ),
    );
  }
}


class _DetailRow
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 9,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 17,
            color:
                Colors.black45,
          ),
          const SizedBox(
            width: 9,
          ),
          SizedBox(
            width: 125,
            child: Text(
              label,
              style:
                  AppTextStyles.captionSmall.copyWith(
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style:
                  AppTextStyles.bodySmall.copyWith(
                fontWeight:
                    FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _MedicationStateCard
    extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  final String? primaryLabel;
  final VoidCallback? onPrimary;

  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  const _MedicationStateCard({
    required this.icon,
    required this.title,
    required this.message,
    this.primaryLabel,
    this.onPrimary,
    this.secondaryLabel,
    this.onSecondary,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width:
          double.infinity,
      padding:
          const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          Container(
            width: 66,
            height: 66,
            decoration: BoxDecoration(
              color:
                  AppColors.lightGreen,
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              size: 31,
              color:
                  AppColors.primaryGreen,
            ),
          ),
          const SizedBox(
            height: 17,
          ),
          Text(
            title,
            textAlign:
                TextAlign.center,
            style:
                AppTextStyles.titleSmall.copyWith(
              fontWeight:
                  FontWeight.w800,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            message,
            textAlign:
                TextAlign.center,
            style:
                AppTextStyles.bodySmall.copyWith(
              height: 1.45,
            ),
          ),
          if (primaryLabel !=
                  null &&
              onPrimary != null) ...[
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              width:
                  double.infinity,
              child:
                  ElevatedButton(
                onPressed:
                    onPrimary,
                style:
                    ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor:
                      AppColors.primaryGreen,
                  foregroundColor:
                      Colors.white,
                  minimumSize:
                      const Size(
                    double.infinity,
                    50,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      15,
                    ),
                  ),
                ),
                child:
                    Text(
                  primaryLabel!,
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
          if (secondaryLabel !=
                  null &&
              onSecondary != null) ...[
            const SizedBox(
              height: 5,
            ),
            TextButton(
              onPressed:
                  onSecondary,
              child:
                  Text(
                secondaryLabel!,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


// ============================================================
// DATE HELPERS
// ============================================================

String _formatDate(
  DateTime date,
) {
  final month =
      _monthName(
    date.month,
  );

  return '$month ${date.day}, ${date.year}';
}


String _formatDateTime(
  DateTime date,
) {
  final datePart =
      _formatDate(
    date,
  );

  final hour =
      date.hour == 0
          ? 12
          : date.hour > 12
              ? date.hour - 12
              : date.hour;

  final minute =
      date.minute
          .toString()
          .padLeft(
            2,
            '0',
          );

  final suffix =
      date.hour >= 12
          ? 'PM'
          : 'AM';

  return '$datePart • $hour:$minute $suffix';
}


String _monthName(
  int month,
) {
  const months =
      <String>[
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

  if (month < 1 ||
      month > 12) {
    return '';
  }

  return months[
      month - 1];
}


String _formatNumber(
  double value,
) {
  if (value ==
      value.roundToDouble()) {
    return value
        .toInt()
        .toString();
  }

  return value
      .toString()
      .replaceFirst(
        RegExp(r'0+$'),
        '',
      )
      .replaceFirst(
        RegExp(r'\.$'),
        '');
}