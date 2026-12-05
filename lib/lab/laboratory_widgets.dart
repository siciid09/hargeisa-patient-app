import 'package:flutter/material.dart';

import '../health/health_models.dart';
import 'laboratory_models.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LABORATORY WIDGETS — PRODUCTION
/// ============================================================
///
/// Reusable presentation widgets for laboratory results.
///
/// Rules:
/// - No fake records.
/// - No generated clinical values.
/// - No hard-coded laboratory results.
/// - Missing backend values are simply omitted.
/// - Widgets only present data supplied by the model/controller.
/// ============================================================

abstract final class LaboratoryUiColors {
  static const Color primary =
      Color(0xFF009E49);

  static const Color darkPrimary =
      Color(0xFF007A38);

  static const Color lightPrimary =
      Color(0xFFE9F8F0);

  static const Color background =
      Color(0xFFF7FAF8);

  static const Color text =
      Color(0xFF17212A);

  static const Color muted =
      Color(0xFF687780);

  static const Color border =
      Color(0xFFE4ECE8);

  static const Color critical =
      Color(0xFFC62828);

  static const Color criticalBackground =
      Color(0xFFFFEEEE);

  static const Color pending =
      Color(0xFFB26A00);

  static const Color pendingBackground =
      Color(0xFFFFF6E7);
}

/// ============================================================
/// LABORATORY APP BAR
/// ============================================================

class LaboratoryAppBar
    extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onBack;
  final Future<void> Function()? onRefresh;
  final bool refreshing;

  const LaboratoryAppBar({
    super.key,
    this.title = 'Laboratory',
    this.subtitle =
        'Your laboratory results',
    this.onBack,
    this.onRefresh,
    this.refreshing = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SliverAppBar(
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor:
          LaboratoryUiColors.background,
      surfaceTintColor:
          LaboratoryUiColors.background,
      toolbarHeight: 68,
      leading:
          onBack == null
              ? null
              : IconButton(
                  tooltip: 'Back',
                  onPressed: onBack,
                  icon:
                      const Icon(
                    Icons
                        .arrow_back_rounded,
                    color:
                        LaboratoryUiColors
                            .text,
                  ),
                ),
      titleSpacing:
          onBack == null
              ? 18
              : 0,
      title:
          Row(
        children: [
          const LaboratoryBrandIcon(),
          const SizedBox(
            width: 11,
          ),
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(
                  color:
                      LaboratoryUiColors
                          .text,
                  fontSize: 19,
                  fontWeight:
                      FontWeight.w900,
                  letterSpacing:
                      -.35,
                ),
              ),
              const SizedBox(
                height: 1,
              ),
              Text(
                subtitle,
                style:
                    const TextStyle(
                  color:
                      LaboratoryUiColors
                          .muted,
                  fontSize: 9,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        if (onRefresh != null)
          Padding(
            padding:
                const EdgeInsets.only(
              right: 12,
            ),
            child:
                Material(
              color:
                  Colors.white,
              borderRadius:
                  BorderRadius.circular(
                14,
              ),
              child:
                  InkWell(
                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
                onTap:
                    refreshing
                        ? null
                        : () =>
                            onRefresh!(),
                child:
                    SizedBox(
                  width: 43,
                  height: 43,
                  child:
                      refreshing
                          ? const Padding(
                              padding:
                                  EdgeInsets.all(
                                12,
                              ),
                              child:
                                  CircularProgressIndicator(
                                strokeWidth:
                                    2,
                                color:
                                    LaboratoryUiColors
                                        .darkPrimary,
                              ),
                            )
                          : const Icon(
                              Icons
                                  .refresh_rounded,
                              color:
                                  LaboratoryUiColors
                                      .darkPrimary,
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

/// ============================================================
/// BRAND ICON
/// ============================================================

class LaboratoryBrandIcon
    extends StatelessWidget {
  const LaboratoryBrandIcon({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width: 42,
      height: 42,
      decoration:
          BoxDecoration(
        color:
            LaboratoryUiColors
                .lightPrimary,
        borderRadius:
            BorderRadius.circular(
          14,
        ),
      ),
      child:
          const Icon(
        Icons.science_rounded,
        color:
            LaboratoryUiColors
                .darkPrimary,
        size: 21,
      ),
    );
  }
}

/// ============================================================
/// SUMMARY
/// ============================================================

class LaboratorySummaryRow
    extends StatelessWidget {
  final LaboratorySummary summary;

  const LaboratorySummaryRow({
    super.key,
    required this.summary,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        Expanded(
          child:
              LaboratoryStatCard(
            icon:
                Icons.science_rounded,
            label: 'Total',
            value:
                summary.total,
          ),
        ),
        const SizedBox(
          width: 9,
        ),
        Expanded(
          child:
              LaboratoryStatCard(
            icon:
                Icons
                    .check_circle_outline_rounded,
            label: 'Available',
            value:
                summary.available,
          ),
        ),
        const SizedBox(
          width: 9,
        ),
        Expanded(
          child:
              LaboratoryStatCard(
            icon:
                Icons
                    .hourglass_empty_rounded,
            label: 'Pending',
            value:
                summary.pending,
          ),
        ),
        const SizedBox(
          width: 9,
        ),
        Expanded(
          child:
              LaboratoryStatCard(
            icon:
                Icons
                    .priority_high_rounded,
            label: 'Critical',
            value:
                summary.critical,
          ),
        ),
      ],
    );
  }
}

/// ============================================================
/// STAT CARD
/// ============================================================

class LaboratoryStatCard
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;

  const LaboratoryStatCard({
    super.key,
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
        horizontal: 8,
        vertical: 13,
      ),
      decoration:
          BoxDecoration(
        color:
            Colors.white,
        borderRadius:
            BorderRadius.circular(
          17,
        ),
        border:
            Border.all(
          color:
              LaboratoryUiColors
                  .border,
        ),
      ),
      child:
          Column(
        children: [
          Icon(
            icon,
            color:
                LaboratoryUiColors
                    .darkPrimary,
            size: 19,
          ),
          const SizedBox(
            height: 7,
          ),
          Text(
            value.toString(),
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .text,
              fontSize: 18,
              fontWeight:
                  FontWeight.w900,
            ),
          ),
          const SizedBox(
            height: 2,
          ),
          Text(
            label,
            maxLines: 1,
            overflow:
                TextOverflow.ellipsis,
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .muted,
              fontSize: 8.5,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// RESULT CARD
/// ============================================================

class LaboratoryResultCard
    extends StatelessWidget {
  final HealthLabResult result;
  final VoidCallback? onTap;

  const LaboratoryResultCard({
    super.key,
    required this.result,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final model =
        LaboratoryResultViewModel(
      result: result,
    );

    return Material(
      color:
          Colors.white,
      borderRadius:
          BorderRadius.circular(
        21,
      ),
      child:
          InkWell(
        borderRadius:
            BorderRadius.circular(
          21,
        ),
        onTap: onTap,
        child:
            Padding(
          padding:
              const EdgeInsets.all(
            16,
          ),
          child:
              Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  _ResultIcon(
                    critical:
                        model.isCritical,
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child:
                        Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Text(
                          model.title,
                          maxLines: 2,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                          style:
                              const TextStyle(
                            color:
                                LaboratoryUiColors
                                    .text,
                            fontSize: 15,
                            fontWeight:
                                FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                        if (model
                            .resultDateDisplay
                            .isNotEmpty) ...[
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons
                                    .calendar_today_outlined,
                                size: 12,
                                color:
                                    LaboratoryUiColors
                                        .muted,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Text(
                                model
                                    .resultDateDisplay,
                                style:
                                    const TextStyle(
                                  color:
                                      LaboratoryUiColors
                                          .muted,
                                  fontSize: 9.5,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (onTap != null)
                    const Icon(
                      Icons
                          .chevron_right_rounded,
                      color:
                          LaboratoryUiColors
                              .muted,
                    ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              if (model
                  .hasResultValue)
                _ResultValueBox(
                  model: model,
                ),
              const SizedBox(
                height: 11,
              ),
              _ResultStatusRow(
                model: model,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ============================================================
/// RESULT ICON
/// ============================================================

class _ResultIcon
    extends StatelessWidget {
  final bool critical;

  const _ResultIcon({
    required this.critical,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width: 45,
      height: 45,
      decoration:
          BoxDecoration(
        color:
            critical
                ? LaboratoryUiColors
                    .criticalBackground
                : LaboratoryUiColors
                    .lightPrimary,
        borderRadius:
            BorderRadius.circular(
          15,
        ),
      ),
      child:
          Icon(
        Icons.biotech_rounded,
        color:
            critical
                ? LaboratoryUiColors
                    .critical
                : LaboratoryUiColors
                    .darkPrimary,
        size: 22,
      ),
    );
  }
}

/// ============================================================
/// RESULT VALUE
/// ============================================================

class _ResultValueBox
    extends StatelessWidget {
  final LaboratoryResultViewModel model;

  const _ResultValueBox({
    required this.model,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width:
          double.infinity,
      padding:
          const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 12,
      ),
      decoration:
          BoxDecoration(
        color:
            LaboratoryUiColors
                .background,
        borderRadius:
            BorderRadius.circular(
          14,
        ),
      ),
      child:
          Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Expanded(
            child:
                Text(
              'Result',
              style:
                  TextStyle(
                color:
                    LaboratoryUiColors
                        .muted,
                fontSize: 9.5,
                fontWeight:
                    FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child:
                Text(
              model.valueDisplay,
              textAlign:
                  TextAlign.end,
              style:
                  TextStyle(
                color:
                    model.isCritical
                        ? LaboratoryUiColors
                            .critical
                        : LaboratoryUiColors
                            .text,
                fontSize: 13,
                fontWeight:
                    FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// RESULT STATUS
/// ============================================================

class _ResultStatusRow
    extends StatelessWidget {
  final LaboratoryResultViewModel model;

  const _ResultStatusRow({
    required this.model,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        LaboratoryStatusBadge(
          result:
              model.result,
        ),
        if (model.isCritical) ...[
          const SizedBox(
            width: 7,
          ),
          const LaboratoryBadge(
            label: 'Critical',
            foreground:
                LaboratoryUiColors
                    .critical,
            background:
                LaboratoryUiColors
                    .criticalBackground,
          ),
        ],
        const Spacer(),
        if (model.resultDateDisplay
            .isNotEmpty)
          Text(
            model.resultDateDisplay,
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .muted,
              fontSize: 9,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

/// ============================================================
/// STATUS BADGE
/// ============================================================

class LaboratoryStatusBadge
    extends StatelessWidget {
  final HealthLabResult result;

  const LaboratoryStatusBadge({
    super.key,
    required this.result,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final model =
        LaboratoryResultViewModel(
      result: result,
    );

    final foreground =
        model.isCritical
            ? LaboratoryUiColors
                .critical
            : model.isFinal
                ? LaboratoryUiColors
                    .darkPrimary
                : LaboratoryUiColors
                    .pending;

    final background =
        model.isCritical
            ? LaboratoryUiColors
                .criticalBackground
            : model.isFinal
                ? LaboratoryUiColors
                    .lightPrimary
                : LaboratoryUiColors
                    .pendingBackground;

    return LaboratoryBadge(
      label:
          laboratoryStatusLabel(
        result,
      ),
      foreground:
          foreground,
      background:
          background,
    );
  }
}

/// ============================================================
/// GENERIC BADGE
/// ============================================================

class LaboratoryBadge
    extends StatelessWidget {
  final String label;
  final Color foreground;
  final Color background;

  const LaboratoryBadge({
    super.key,
    required this.label,
    required this.foreground,
    required this.background,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration:
          BoxDecoration(
        color:
            background,
        borderRadius:
            BorderRadius.circular(
          9,
        ),
      ),
      child:
          Text(
        label,
        style:
            TextStyle(
          color:
              foreground,
          fontSize: 9,
          fontWeight:
              FontWeight.w800,
        ),
      ),
    );
  }
}

/// ============================================================
/// CRITICAL RESULT BANNER
/// ============================================================

class LaboratoryCriticalBanner
    extends StatelessWidget {
  const LaboratoryCriticalBanner({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.all(
        14,
      ),
      decoration:
          BoxDecoration(
        color:
            LaboratoryUiColors
                .criticalBackground,
        borderRadius:
            BorderRadius.circular(
          16,
        ),
        border:
            Border.all(
          color:
              const Color(
            0xFFF2CACA,
          ),
        ),
      ),
      child:
          const Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            Icons
                .priority_high_rounded,
            color:
                LaboratoryUiColors
                    .critical,
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child:
                Text(
              'This laboratory result is marked as critical in your medical record. Please discuss it with your healthcare professional.',
              style:
                  TextStyle(
                color:
                    Color(0xFF8E2020),
                fontSize: 11.5,
                height: 1.35,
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

/// ============================================================
/// RESULT DETAILS SHEET
/// ============================================================

class LaboratoryResultDetailsSheet
    extends StatelessWidget {
  final HealthLabResult result;

  const LaboratoryResultDetailsSheet({
    super.key,
    required this.result,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final model =
        LaboratoryResultViewModel(
      result: result,
    );

    final details =
        LaboratoryResultDetails
            .fromResult(
      result,
    );

    return Container(
      constraints:
          BoxConstraints(
        maxHeight:
            MediaQuery.sizeOf(
                  context,
                ).height *
                .88,
      ),
      decoration:
          const BoxDecoration(
        color:
            Colors.white,
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(
            28,
          ),
        ),
      ),
      child:
          Column(
        children: [
          const SizedBox(
            height: 9,
          ),
          Container(
            width: 42,
            height: 4,
            decoration:
                BoxDecoration(
              color:
                  LaboratoryUiColors
                      .border,
              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets
                    .fromLTRB(
              20,
              16,
              14,
              12,
            ),
            child:
                Row(
              children: [
                _ResultIcon(
                  critical:
                      model.isCritical,
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child:
                      Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        model.title,
                        maxLines: 2,
                        overflow:
                            TextOverflow
                                .ellipsis,
                        style:
                            const TextStyle(
                          color:
                              LaboratoryUiColors
                                  .text,
                          fontSize: 16,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      LaboratoryStatusBadge(
                        result:
                            result,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip:
                      'Close',
                  onPressed:
                      () =>
                          Navigator.of(
                        context,
                      ).pop(),
                  icon:
                      const Icon(
                    Icons
                        .close_rounded,
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1,
          ),
          Expanded(
            child:
                ListView(
              physics:
                  const BouncingScrollPhysics(),
              padding:
                  const EdgeInsets
                      .fromLTRB(
                20,
                18,
                20,
                30,
              ),
              children: [
                if (model.isCritical) ...[
                  const LaboratoryCriticalBanner(),
                  const SizedBox(
                    height: 14,
                  ),
                ],

                for (final item
                    in details.items)
                  LaboratoryDetailBlock(
                    item: item,
                  ),

                _IdentifierDetails(
                  result: result,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// DETAIL BLOCK
/// ============================================================

class LaboratoryDetailBlock
    extends StatelessWidget {
  final LaboratoryDetailItem item;

  const LaboratoryDetailBlock({
    super.key,
    required this.item,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    if (!item.hasValue) {
      return const SizedBox.shrink();
    }

    return Container(
      width:
          double.infinity,
      margin:
          const EdgeInsets.only(
        bottom: 11,
      ),
      padding:
          const EdgeInsets.all(
        14,
      ),
      decoration:
          BoxDecoration(
        color:
            LaboratoryUiColors
                .background,
        borderRadius:
            BorderRadius.circular(
          15,
        ),
        border:
            Border.all(
          color:
              LaboratoryUiColors
                  .border,
        ),
      ),
      child:
          Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            item.label,
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .muted,
              fontSize: 9.5,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: 6,
          ),
          Text(
            item.value,
            style:
                TextStyle(
              color:
                  item.critical
                      ? LaboratoryUiColors
                          .critical
                      : LaboratoryUiColors
                          .text,
              fontSize:
                  item.emphasize
                      ? 19
                      : 12.5,
              fontWeight:
                  item.emphasize
                      ? FontWeight.w900
                      : FontWeight.w600,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// IDENTIFIERS
/// ============================================================

class _IdentifierDetails
    extends StatelessWidget {
  final HealthLabResult result;

  const _IdentifierDetails({
    required this.result,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final model =
        LaboratoryResultViewModel(
      result: result,
    );

    final identifiers =
        <MapEntry<String, String>>[
      if (_has(model.id))
        MapEntry(
          'Result ID',
          model.id,
        ),
      if (_has(model.labOrderId))
        MapEntry(
          'Laboratory order',
          model.labOrderId!,
        ),
      if (_has(model.specimenId))
        MapEntry(
          'Specimen',
          model.specimenId!,
        ),
      if (_has(model.encounterId))
        MapEntry(
          'Encounter',
          model.encounterId!,
        ),
    ];

    if (identifiers.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin:
          const EdgeInsets.only(
        top: 3,
      ),
      padding:
          const EdgeInsets.all(
        14,
      ),
      decoration:
          BoxDecoration(
        color:
            Colors.white,
        borderRadius:
            BorderRadius.circular(
          15,
        ),
        border:
            Border.all(
          color:
              LaboratoryUiColors
                  .border,
        ),
      ),
      child:
          Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Record references',
            style:
                TextStyle(
              color:
                  LaboratoryUiColors
                      .text,
              fontSize: 11,
              fontWeight:
                  FontWeight.w900,
            ),
          ),
          const SizedBox(
            height: 9,
          ),
          for (final entry
              in identifiers)
            Padding(
              padding:
                  const EdgeInsets
                      .only(
                bottom: 7,
              ),
              child:
                  Row(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  SizedBox(
                    width: 105,
                    child:
                        Text(
                      entry.key,
                      style:
                          const TextStyle(
                        color:
                            LaboratoryUiColors
                                .muted,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                  ),
                  Expanded(
                    child:
                        Text(
                      entry.value,
                      style:
                          const TextStyle(
                        color:
                            LaboratoryUiColors
                                .text,
                        fontSize: 9.5,
                        fontWeight:
                            FontWeight.w600,
                      ),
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

/// ============================================================
/// EMPTY STATE
/// ============================================================

class LaboratoryEmptyState
    extends StatelessWidget {
  final bool searching;
  final bool filtered;
  final VoidCallback? onClearSearch;
  final VoidCallback? onShowAll;

  const LaboratoryEmptyState({
    super.key,
    this.searching = false,
    this.filtered = false,
    this.onClearSearch,
    this.onShowAll,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final title =
        searching
            ? 'No matching results'
            : filtered
                ? 'No results in this filter'
                : 'No laboratory results';

    final message =
        searching
            ? 'Try a different search term.'
            : filtered
                ? 'There are no laboratory results matching the selected filter.'
                : 'Your laboratory results will appear here when they are recorded in your medical record.';

    return Container(
      width:
          double.infinity,
      margin:
          const EdgeInsets.symmetric(
        vertical: 12,
      ),
      padding:
          const EdgeInsets.fromLTRB(
        22,
        30,
        22,
        30,
      ),
      decoration:
          BoxDecoration(
        color:
            Colors.white,
        borderRadius:
            BorderRadius.circular(
          22,
        ),
        border:
            Border.all(
          color:
              LaboratoryUiColors
                  .border,
        ),
      ),
      child:
          Column(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration:
                BoxDecoration(
              color:
                  LaboratoryUiColors
                      .lightPrimary,
              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),
            child:
                const Icon(
              Icons
                  .science_outlined,
              color:
                  LaboratoryUiColors
                      .darkPrimary,
              size: 29,
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            title,
            textAlign:
                TextAlign.center,
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .text,
              fontSize: 15,
              fontWeight:
                  FontWeight.w900,
            ),
          ),
          const SizedBox(
            height: 7,
          ),
          Text(
            message,
            textAlign:
                TextAlign.center,
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .muted,
              fontSize: 11.5,
              height: 1.4,
              fontWeight:
                  FontWeight.w500,
            ),
          ),
          if (searching &&
              onClearSearch !=
                  null) ...[
            const SizedBox(
              height: 14,
            ),
            OutlinedButton(
              onPressed:
                  onClearSearch,
              child:
                  const Text(
                'Clear search',
              ),
            ),
          ] else if (filtered &&
              onShowAll !=
                  null) ...[
            const SizedBox(
              height: 14,
            ),
            OutlinedButton(
              onPressed:
                  onShowAll,
              child:
                  const Text(
                'Show all results',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// ============================================================
/// SEARCH FIELD
/// ============================================================

class LaboratorySearchField
    extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final String hintText;

  const LaboratorySearchField({
    super.key,
    required this.controller,
    this.onChanged,
    this.onClear,
    this.hintText =
        'Search laboratory results',
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return TextField(
      controller:
          controller,
      onChanged:
          onChanged,
      textInputAction:
          TextInputAction.search,
      decoration:
          InputDecoration(
        hintText:
            hintText,
        prefixIcon:
            const Icon(
          Icons.search_rounded,
        ),
        suffixIcon:
            controller.text
                    .trim()
                    .isNotEmpty
                ? IconButton(
                    tooltip:
                        'Clear search',
                    onPressed:
                        onClear ??
                            () =>
                                controller
                                    .clear(),
                    icon:
                        const Icon(
                      Icons
                          .close_rounded,
                    ),
                  )
                : null,
        filled: true,
        fillColor:
            Colors.white,
        contentPadding:
            const EdgeInsets
                .symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
            17,
          ),
          borderSide:
              const BorderSide(
            color:
                LaboratoryUiColors
                    .border,
          ),
        ),
        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
            17,
          ),
          borderSide:
              const BorderSide(
            color:
                LaboratoryUiColors
                    .border,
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
            color:
                LaboratoryUiColors
                    .primary,
            width: 1.3,
          ),
        ),
      ),
    );
  }
}

/// ============================================================
/// LOADING
/// ============================================================

class LaboratoryLoadingView
    extends StatelessWidget {
  final String message;

  const LaboratoryLoadingView({
    super.key,
    this.message =
        'Loading your laboratory results…',
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child:
          Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          const CircularProgressIndicator(
            color:
                LaboratoryUiColors
                    .primary,
          ),
          const SizedBox(
            height: 14,
          ),
          Text(
            message,
            style:
                const TextStyle(
              color:
                  LaboratoryUiColors
                      .muted,
              fontSize: 11.5,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// ERROR VIEW
/// ============================================================

class LaboratoryErrorView
    extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const LaboratoryErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child:
          Padding(
        padding:
            const EdgeInsets.all(
          24,
        ),
        child:
            Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            const Icon(
              Icons
                  .error_outline_rounded,
              color:
                  LaboratoryUiColors
                      .critical,
              size: 44,
            ),
            const SizedBox(
              height: 14,
            ),
            const Text(
              'Unable to load laboratory results',
              textAlign:
                  TextAlign.center,
              style:
                  TextStyle(
                color:
                    LaboratoryUiColors
                        .text,
                fontSize: 16,
                fontWeight:
                    FontWeight.w900,
              ),
            ),
            const SizedBox(
              height: 7,
            ),
            Text(
              message,
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                color:
                    LaboratoryUiColors
                        .muted,
                fontSize: 11.5,
                height: 1.4,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(
                height: 17,
              ),
              ElevatedButton.icon(
                onPressed:
                    onRetry,
                icon:
                    const Icon(
                  Icons
                      .refresh_rounded,
                ),
                label:
                    const Text(
                  'Try again',
                ),
                style:
                    ElevatedButton
                        .styleFrom(
                  backgroundColor:
                      LaboratoryUiColors
                          .primary,
                  foregroundColor:
                      Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 20,
                    vertical: 13,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      13,
                    ),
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

/// ============================================================
/// SIGNED-OUT VIEW
/// ============================================================

class LaboratorySignedOutView
    extends StatelessWidget {
  const LaboratorySignedOutView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child:
          Padding(
        padding:
            const EdgeInsets.all(
          24,
        ),
        child:
            Container(
          padding:
              const EdgeInsets.all(
            24,
          ),
          decoration:
              BoxDecoration(
            color:
                Colors.white,
            borderRadius:
                BorderRadius.circular(
              22,
            ),
            border:
                Border.all(
              color:
                  LaboratoryUiColors
                      .border,
            ),
          ),
          child:
              const Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              Icon(
                Icons
                    .lock_outline_rounded,
                color:
                    LaboratoryUiColors
                        .darkPrimary,
                size: 38,
              ),
              SizedBox(
                height: 14,
              ),
              Text(
                'Sign in to view your laboratory results',
                textAlign:
                    TextAlign.center,
                style:
                    TextStyle(
                  color:
                      LaboratoryUiColors
                          .text,
                  fontSize: 16,
                  fontWeight:
                      FontWeight.w900,
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Text(
                'Your laboratory information is private and available only to your authenticated account.',
                textAlign:
                    TextAlign.center,
                style:
                    TextStyle(
                  color:
                      LaboratoryUiColors
                          .muted,
                  fontSize: 11.5,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ============================================================
/// STATUS LABEL
/// ============================================================

String laboratoryStatusLabel(
  HealthLabResult result,
) {
  final model =
      LaboratoryResultViewModel(
    result: result,
  );

  if (model.isCritical) {
    return 'Critical result';
  }

  final value =
      model.status.trim();

  if (value.isEmpty) {
    return model.hasResultValue
        ? 'Available'
        : 'Pending';
  }

  switch (
      value.toLowerCase()) {
    case 'final':
      return 'Final';

    case 'completed':
    case 'complete':
      return 'Completed';

    case 'verified':
      return 'Verified';

    case 'available':
      return 'Available';

    case 'released':
      return 'Released';

    case 'resulted':
      return 'Resulted';

    case 'preliminary':
      return 'Preliminary';

    case 'pending':
      return 'Pending';

    case 'ordered':
    case 'order':
      return 'Ordered';

    case 'processing':
      return 'Processing';

    case 'in_progress':
    case 'in-progress':
      return 'In progress';

    case 'received':
      return 'Received';

    case 'collected':
      return 'Collected';

    default:
      return _humanizeStatus(
        value,
      );
  }
}

/// ============================================================
/// SAFE HELPERS
/// ============================================================

bool _has(
  String? value,
) {
  return value != null &&
      value.trim().isNotEmpty;
}

String _humanizeStatus(
  String value,
) {
  final parts =
      value
          .replaceAll(
            '-',
            ' ',
          )
          .replaceAll(
            '_',
            ' ',
          )
          .split(
            RegExp(r'\s+'),
          )
          .where(
            (part) =>
                part.trim().isNotEmpty,
          );

  return parts
      .map(
        (part) =>
            '${part[0].toUpperCase()}'
            '${part.substring(1).toLowerCase()}',
      )
      .join(' ');
}