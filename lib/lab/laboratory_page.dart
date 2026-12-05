import 'package:flutter/material.dart';
import 'package:hargeisa_app/lab/laboratory_models.dart';

import '../health/health_models.dart';
import 'laboratory_controller.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// LABORATORY PAGE — PRODUCTION
/// ============================================================
///
/// Patient-facing laboratory results.
///
/// Data source:
///
///     GET /patients/me/health
///
/// No fake laboratory results are created.
/// Every displayed result comes from the authenticated
/// patient's real backend health record.
/// ============================================================

class LaboratoryPage extends StatefulWidget {
  final LaboratoryController? controller;
  final VoidCallback? onBack;

  const LaboratoryPage({
    super.key,
    this.controller,
    this.onBack,
  });

  @override
  State<LaboratoryPage> createState() =>
      _LaboratoryPageState();
}

class _LaboratoryPageState
    extends State<LaboratoryPage> {
  late final LaboratoryController _controller;

  bool _ownsController = false;

  final TextEditingController
      _searchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.controller != null) {
      _controller =
          widget.controller!;
    } else {
      _controller =
          LaboratoryController();

      _ownsController = true;
    }

    _controller.addListener(
      _onControllerChanged,
    );

    _searchController.addListener(
      _onSearchChanged,
    );

    WidgetsBinding.instance
        .addPostFrameCallback(
      (_) {
        if (mounted) {
          _initialize();
        }
      },
    );
  }

  Future<void> _initialize() async {
    try {
      await _controller.initialize();
    } catch (_) {
      // Controller owns error state.
    }
  }

  void _onControllerChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  void _onSearchChanged() {
    final value =
        _searchController.text;

    if (value ==
        _controller.searchQuery) {
      return;
    }

    _controller.setSearchQuery(
      value,
    );
  }

  Future<void> _refresh() async {
    try {
      await _controller.refresh();
    } catch (_) {
      // Controller owns refresh errors.
    }
  }

  @override
  void dispose() {
    _searchController
        .removeListener(
      _onSearchChanged,
    );

    _searchController.dispose();

    _controller.removeListener(
      _onControllerChanged,
    );

    if (_ownsController) {
      _controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          _LaboratoryColors.background,
      body: SafeArea(
        bottom: false,
        child: _buildBody(
          context,
        ),
      ),
    );
  }

  // ============================================================
  // BODY
  // ============================================================

  Widget _buildBody(
    BuildContext context,
  ) {
    if (_controller
        .isCheckingAuth) {
      return const _LoadingView(
        message:
            'Checking your session…',
      );
    }

    if (!_controller
        .isAuthenticated) {
      return _SignedOutView(
        onBack:
            widget.onBack,
      );
    }

    if (_controller.isLoading &&
        !_controller.hasLoaded) {
      return const _LoadingView(
        message:
            'Loading your laboratory results…',
      );
    }

    if (_controller.hasError &&
        !_controller.hasData) {
      return _ErrorView(
        message:
            _controller.errorMessage ??
                'Unable to load your laboratory results.',
        onRetry:
            _controller.load,
        onBack:
            widget.onBack,
      );
    }

    return _buildContent(
      context,
    );
  }

  // ============================================================
  // CONTENT
  // ============================================================

  Widget _buildContent(
    BuildContext context,
  ) {
    return RefreshIndicator(
      color:
          _LaboratoryColors.primary,
      backgroundColor:
          Colors.white,
      onRefresh:
          _refresh,
      child: CustomScrollView(
        physics:
            const AlwaysScrollableScrollPhysics(
          parent:
              BouncingScrollPhysics(),
        ),
        slivers: [
          _buildAppBar(),

          SliverToBoxAdapter(
            child:
                _buildHeader(),
          ),

          SliverToBoxAdapter(
            child:
                _buildStatistics(),
          ),

          SliverToBoxAdapter(
            child:
                _buildSearch(),
          ),

          SliverToBoxAdapter(
            child:
                _buildFilters(),
          ),

          if (_controller.isRefreshing)
            const SliverToBoxAdapter(
              child: Padding(
                padding:
                    EdgeInsets.fromLTRB(
                  18,
                  0,
                  18,
                  8,
                ),
                child:
                    LinearProgressIndicator(
                  minHeight: 2,
                ),
              ),
            ),

          if (_controller.hasError &&
              _controller.hasData)
            SliverToBoxAdapter(
              child:
                  _buildInlineError(),
            ),

          _buildResultsSliver(),

          const SliverToBoxAdapter(
            child:
                SizedBox(
              height: 32,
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
      scrolledUnderElevation: 0,
      backgroundColor:
          _LaboratoryColors.background,
      surfaceTintColor:
          _LaboratoryColors.background,
      toolbarHeight: 68,
      leading:
          widget.onBack == null
              ? null
              : IconButton(
                  tooltip: 'Back',
                  onPressed:
                      widget.onBack,
                  icon:
                      const Icon(
                    Icons
                        .arrow_back_rounded,
                  ),
                ),
      titleSpacing:
          widget.onBack == null
              ? 18
              : 0,
      title:
          const Row(
        children: [
          _BrandIcon(),
          SizedBox(
            width: 11,
          ),
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'Laboratory',
                style:
                    TextStyle(
                  color:
                      _LaboratoryColors.text,
                  fontSize: 19,
                  fontWeight:
                      FontWeight.w900,
                  letterSpacing:
                      -0.35,
                ),
              ),
              SizedBox(
                height: 1,
              ),
              Text(
                'Your laboratory results',
                style:
                    TextStyle(
                  color:
                      _LaboratoryColors.muted,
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
        Padding(
          padding:
              const EdgeInsets.only(
            right: 12,
          ),
          child: Material(
            color:
                Colors.white,
            borderRadius:
                BorderRadius.circular(
              14,
            ),
            child: InkWell(
              borderRadius:
                  BorderRadius.circular(
                14,
              ),
              onTap:
                  _controller.isRefreshing
                      ? null
                      : _refresh,
              child:
                  const SizedBox(
                width: 43,
                height: 43,
                child: Icon(
                  Icons
                      .refresh_rounded,
                  color:
                      _LaboratoryColors.darkPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        10,
        18,
        4,
      ),
      child:
          Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Laboratory results',
            style:
                const TextStyle(
              color:
                  _LaboratoryColors.text,
              fontSize: 25,
              fontWeight:
                  FontWeight.w900,
              letterSpacing:
                  -0.7,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            _controller.totalCount ==
                    0
                ? 'No laboratory results are currently recorded.'
                : '${_controller.totalCount} laboratory result${_controller.totalCount == 1 ? '' : 's'} in your record.',
            style:
                const TextStyle(
              color:
                  _LaboratoryColors.muted,
              fontSize: 12,
              fontWeight:
                  FontWeight.w500,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // STATISTICS
  // ============================================================

  Widget _buildStatistics() {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        16,
        18,
        8,
      ),
      child:
          Row(
        children: [
          Expanded(
            child:
                _StatCard(
              icon:
                  Icons.science_rounded,
              label: 'Total',
              value:
                  _controller.totalCount,
            ),
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child:
                _StatCard(
              icon:
                  Icons.check_circle_outline_rounded,
              label: 'Available',
              value:
                  _controller.availableCount,
            ),
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child:
                _StatCard(
              icon:
                  Icons.hourglass_empty_rounded,
              label: 'Pending',
              value:
                  _controller.pendingCount,
            ),
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child:
                _StatCard(
              icon:
                  Icons.priority_high_rounded,
              label: 'Critical',
              value:
                  _controller.criticalCount,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SEARCH
  // ============================================================

  Widget _buildSearch() {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        12,
        18,
        4,
      ),
      child:
          TextField(
        controller:
            _searchController,
        textInputAction:
            TextInputAction.search,
        decoration:
            InputDecoration(
          hintText:
              'Search laboratory results',
          prefixIcon:
              const Icon(
            Icons.search_rounded,
          ),
          suffixIcon:
              _controller.hasSearch
                  ? IconButton(
                      tooltip:
                          'Clear search',
                      onPressed: () {
                        _searchController
                            .clear();
                      },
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
                  _LaboratoryColors.border,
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
                  _LaboratoryColors.border,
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
                  _LaboratoryColors.primary,
              width: 1.3,
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // FILTERS
  // ============================================================

  Widget _buildFilters() {
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        12,
        18,
        8,
      ),
      child:
          SingleChildScrollView(
        scrollDirection:
            Axis.horizontal,
        child:
            Row(
          children: [
            _FilterChip(
              label: 'All',
              count:
                  _controller.totalCount,
              selected:
                  _controller.filter ==
                      LaboratoryFilter.all,
              onTap:
                  _controller.showAll,
            ),
            const SizedBox(
              width: 8,
            ),
            _FilterChip(
              label: 'Available',
              count:
                  _controller.availableCount,
              selected:
                  _controller.filter ==
                      LaboratoryFilter.available,
              onTap:
                  _controller.showAvailable,
            ),
            const SizedBox(
              width: 8,
            ),
            _FilterChip(
              label: 'Pending',
              count:
                  _controller.pendingCount,
              selected:
                  _controller.filter ==
                      LaboratoryFilter.pending,
              onTap:
                  _controller.showPending,
            ),
            const SizedBox(
              width: 8,
            ),
            _FilterChip(
              label: 'Critical',
              count:
                  _controller.criticalCount,
              selected:
                  _controller.filter ==
                      LaboratoryFilter.critical,
              onTap:
                  _controller.showCritical,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // INLINE ERROR
  // ============================================================

  Widget _buildInlineError() {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        18,
        6,
        18,
        10,
      ),
      padding:
          const EdgeInsets.all(
        13,
      ),
      decoration:
          BoxDecoration(
        color:
            const Color(0xFFFFF3F2),
        borderRadius:
            BorderRadius.circular(
          15,
        ),
        border:
            Border.all(
          color:
              const Color(0xFFF3D1CF),
        ),
      ),
      child:
          Row(
        children: [
          const Icon(
            Icons
                .error_outline_rounded,
            color:
                Color(0xFFC62828),
            size: 20,
          ),
          const SizedBox(
            width: 9,
          ),
          Expanded(
            child:
                Text(
              _controller
                      .errorMessage ??
                  'Some laboratory information could not be refreshed.',
              style:
                  const TextStyle(
                color:
                    _LaboratoryColors.text,
                fontSize: 11.5,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed:
                _controller.refresh,
            child:
                const Text(
              'Retry',
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RESULTS SLIVER
  // ============================================================

  Widget _buildResultsSliver() {
    final results =
        _controller.visibleResults;

    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child:
            _EmptyResults(
          hasSearch:
              _controller.hasSearch,
          filter:
              _controller.filter,
          onClearSearch:
              _controller.hasSearch
                  ? _controller
                      .clearSearch
                  : null,
          onShowAll:
              _controller.filter !=
                      LaboratoryFilter.all
                  ? _controller.showAll
                  : null,
        ),
      );
    }

    return SliverList(
      delegate:
          SliverChildBuilderDelegate(
        (
          context,
          index,
        ) {
          final result =
              results[index];

          return Padding(
            padding:
                EdgeInsets.fromLTRB(
              18,
              index == 0
                  ? 8
                  : 6,
              18,
              index ==
                      results.length - 1
                  ? 8
                  : 6,
            ),
            child:
                _ResultCard(
              result:
                  result,
              onTap:
                  () => _showResultDetails(
                context,
                result,
              ),
            ),
          );
        },
        childCount:
            results.length,
      ),
    );
  }

  // ============================================================
  // RESULT DETAILS
  // ============================================================

  void _showResultDetails(
    BuildContext context,
    HealthLabResult result,
  ) {
    _controller.selectResult(
      result,
    );

    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor:
          Colors.transparent,
      builder:
          (context) {
        return _ResultDetailsSheet(
          result:
              result,
        );
      },
    ).whenComplete(() {
      _controller.clearSelection();
    });
  }
}

// ============================================================
// BRAND ICON
// ============================================================

class _BrandIcon
    extends StatelessWidget {
  const _BrandIcon();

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
            _LaboratoryColors.lightPrimary,
        borderRadius:
            BorderRadius.circular(
          14,
        ),
      ),
      child:
          const Icon(
        Icons.science_rounded,
        color:
            _LaboratoryColors.darkPrimary,
        size: 21,
      ),
    );
  }
}

// ============================================================
// STAT CARD
// ============================================================

class _StatCard
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;

  const _StatCard({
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
              _LaboratoryColors.border,
        ),
      ),
      child:
          Column(
        children: [
          Icon(
            icon,
            color:
                _LaboratoryColors.darkPrimary,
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
                  _LaboratoryColors.text,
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
                  _LaboratoryColors.muted,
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

// ============================================================
// FILTER CHIP
// ============================================================

class _FilterChip
    extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Material(
      color:
          selected
              ? _LaboratoryColors.primary
              : Colors.white,
      borderRadius:
          BorderRadius.circular(
        13,
      ),
      child:
          InkWell(
        borderRadius:
            BorderRadius.circular(
          13,
        ),
        onTap: onTap,
        child:
            Padding(
          padding:
              const EdgeInsets
                  .symmetric(
            horizontal: 13,
            vertical: 9,
          ),
          child:
              Row(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              Text(
                label,
                style:
                    TextStyle(
                  color:
                      selected
                          ? Colors.white
                          : _LaboratoryColors.text,
                  fontSize: 10.5,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              Container(
                padding:
                    const EdgeInsets
                        .symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration:
                    BoxDecoration(
                  color:
                      selected
                          ? Colors.white
                              .withOpacity(
                              .18,
                            )
                          : _LaboratoryColors
                              .lightPrimary,
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
                child:
                    Text(
                  count.toString(),
                  style:
                      TextStyle(
                    color:
                        selected
                            ? Colors.white
                            : _LaboratoryColors.darkPrimary,
                    fontSize: 8.5,
                    fontWeight:
                        FontWeight.w900,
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

// ============================================================
// RESULT CARD
// ============================================================

class _ResultCard
    extends StatelessWidget {
  final HealthLabResult result;
  final VoidCallback onTap;

  const _ResultCard({
    required this.result,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final status =
        _statusLabel(
      result,
    );

    final available =
        _isAvailable(
      result,
    );

    final statusColor =
        result.critical
            ? const Color(
                0xFFC62828,
              )
            : available
                ? _LaboratoryColors
                    .darkPrimary
                : const Color(
                    0xFFB26A00,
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
                  Container(
                    width: 45,
                    height: 45,
                    decoration:
                        BoxDecoration(
                      color:
                          result.critical
                              ? const Color(
                                  0xFFFFEEEE,
                                )
                              : _LaboratoryColors
                                  .lightPrimary,
                      borderRadius:
                          BorderRadius.circular(
                        15,
                      ),
                    ),
                    child:
                        Icon(
                      Icons
                          .biotech_rounded,
                      color:
                          result.critical
                              ? const Color(
                                  0xFFC62828,
                                )
                              : _LaboratoryColors
                                  .darkPrimary,
                      size: 22,
                    ),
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
                          result.title
                                  .trim()
                                  .isEmpty
                              ? 'Laboratory result'
                              : result.title,
                          maxLines: 2,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                          style:
                              const TextStyle(
                            color:
                                _LaboratoryColors
                                    .text,
                            fontSize: 15,
                            fontWeight:
                                FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                        if (result.date
                            .trim()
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
                                    _LaboratoryColors
                                        .muted,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Text(
                                result.date,
                                style:
                                    const TextStyle(
                                  color:
                                      _LaboratoryColors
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
                  const SizedBox(
                    width: 8,
                  ),
                  const Icon(
                    Icons
                        .chevron_right_rounded,
                    color:
                        _LaboratoryColors
                            .muted,
                  ),
                ],
              ),

              const SizedBox(
                height: 15,
              ),

              if (result.value
                      .trim()
                      .isNotEmpty)
                Container(
                  width:
                      double.infinity,
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 13,
                    vertical: 12,
                  ),
                  decoration:
                      BoxDecoration(
                    color:
                        _LaboratoryColors
                            .background,
                    borderRadius:
                        BorderRadius.circular(
                      14,
                    ),
                  ),
                  child:
                      Row(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      const Expanded(
                        child:
                            Text(
                          'Result',
                          style:
                              TextStyle(
                            color:
                                _LaboratoryColors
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
                      (result.unit ?? '').trim().isEmpty
                              ? result.value
                              : '${result.value} ${result.unit}',
                          textAlign:
                              TextAlign.end,
                          style:
                              TextStyle(
                            color:
                                result.critical
                                    ? const Color(
                                        0xFFC62828,
                                      )
                                    : _LaboratoryColors
                                        .text,
                            fontSize: 13,
                            fontWeight:
                                FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(
                height: 11,
              ),

              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration:
                        BoxDecoration(
                      color:
                          statusColor
                              .withOpacity(
                        .09,
                      ),
                      borderRadius:
                          BorderRadius.circular(
                        9,
                      ),
                    ),
                    child:
                        Text(
                      status,
                      style:
                          TextStyle(
                        color:
                            statusColor,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.w800,
                      ),
                    ),
                  ),
                  if (result.critical) ...[
                    const SizedBox(
                      width: 7,
                    ),
                    Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration:
                          BoxDecoration(
                        color:
                            const Color(
                          0xFFFFEEEE,
                        ),
                        borderRadius:
                            BorderRadius
                                .circular(
                          9,
                        ),
                      ),
                      child:
                          const Text(
                        'Critical',
                        style:
                            TextStyle(
                          color:
                              Color(
                            0xFFC62828,
                          ),
                          fontSize: 9,
                          fontWeight:
                              FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  const Text(
                    'View details',
                    style:
                        TextStyle(
                      color:
                          _LaboratoryColors
                              .darkPrimary,
                      fontSize: 9.5,
                      fontWeight:
                          FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// RESULT DETAILS SHEET
// ============================================================

class _ResultDetailsSheet
    extends StatelessWidget {
  final HealthLabResult result;

  const _ResultDetailsSheet({
    required this.result,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final raw =
        result.raw;

    final resultText =
        _firstString(
      raw,
      const [
        'result_text',
        'resultText',
      ],
    );

    final conclusion =
        _firstString(
      raw,
      const [
        'conclusion',
      ],
    );

    final resultId =
        _firstString(
      raw,
      const [
        'id',
        'result_id',
        'resultId',
        'lab_result_id',
        'labResultId',
      ],
    );

    final labOrderId =
        _firstString(
      raw,
      const [
        'lab_order_id',
        'labOrderId',
      ],
    );

    final specimenId =
        _firstString(
      raw,
      const [
        'specimen_id',
        'specimenId',
      ],
    );

    final verifiedAt =
        _formatDate(
      raw,
      const [
        'verified_at',
        'verifiedAt',
      ],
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
        color: Colors.white,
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
                  _LaboratoryColors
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
                Container(
                  width: 46,
                  height: 46,
                  decoration:
                      BoxDecoration(
                    color:
                        result.critical
                            ? const Color(
                                0xFFFFEEEE,
                              )
                            : _LaboratoryColors
                                .lightPrimary,
                    borderRadius:
                        BorderRadius.circular(
                      15,
                    ),
                  ),
                  child:
                      Icon(
                    Icons
                        .biotech_rounded,
                    color:
                        result.critical
                            ? const Color(
                                0xFFC62828,
                              )
                            : _LaboratoryColors
                                .darkPrimary,
                  ),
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
                        result.title
                                .trim()
                                .isEmpty
                            ? 'Laboratory result'
                            : result.title,
                        maxLines: 2,
                        overflow:
                            TextOverflow
                                .ellipsis,
                        style:
                            const TextStyle(
                          color:
                              _LaboratoryColors
                                  .text,
                          fontSize: 16,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        _statusLabel(
                          result,
                        ),
                        style:
                            TextStyle(
                          color:
                              result.critical
                                  ? const Color(
                                      0xFFC62828,
                                    )
                                  : _LaboratoryColors
                                      .darkPrimary,
                          fontSize: 10,
                          fontWeight:
                              FontWeight.w800,
                        ),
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
                if (result.critical)
                  _CriticalBanner(),

                if (result.critical)
                  const SizedBox(
                    height: 14,
                  ),

                if (result.value
                        .trim()
                        .isNotEmpty)
               _DetailBlock(
                    label:
                        'Result value',
                    value:
                        (result.unit ?? '')
                                .trim()
                                .isEmpty
                            ? result.value
                            : '${result.value} ${result.unit}',
                    emphasize:
                        true,
                    critical:
                        result.critical,
                  ),

            if ((result.referenceRange ?? '')
    .trim()
    .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Reference range',
                    value:
                          result.referenceRange ?? '',
                  ),

                if (resultText !=
                        null &&
                    resultText
                        .trim()
                        .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Result report',
                    value:
                        resultText,
                  ),

                if (conclusion !=
                        null &&
                    conclusion
                        .trim()
                        .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Conclusion',
                    value:
                        conclusion,
                  ),

                if (result.date
                    .trim()
                    .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Result date',
                    value:
                        result.date,
                  ),

                if (verifiedAt
                    .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Verified',
                    value:
                        verifiedAt,
                  ),

                if (resultId !=
                        null &&
                    resultId
                        .trim()
                        .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Result ID',
                    value:
                        resultId,
                    compact:
                        true,
                  ),

                if (labOrderId !=
                        null &&
                    labOrderId
                        .trim()
                        .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Laboratory order',
                    value:
                        labOrderId,
                    compact:
                        true,
                  ),

                if (specimenId !=
                        null &&
                    specimenId
                        .trim()
                        .isNotEmpty)
                  _DetailBlock(
                    label:
                        'Specimen',
                    value:
                        specimenId,
                    compact:
                        true,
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
// CRITICAL BANNER
// ============================================================

class _CriticalBanner
    extends StatelessWidget {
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
            const Color(0xFFFFEEEE),
        borderRadius:
            BorderRadius.circular(
          16,
        ),
        border:
            Border.all(
          color:
              const Color(0xFFF2CACA),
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
                Color(0xFFC62828),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child:
                Text(
              'This result is marked as critical in your medical record. Please discuss it with your healthcare professional.',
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

// ============================================================
// DETAIL BLOCK
// ============================================================

class _DetailBlock
    extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasize;
  final bool critical;
  final bool compact;

  const _DetailBlock({
    required this.label,
    required this.value,
    this.emphasize = false,
    this.critical = false,
    this.compact = false,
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
        bottom: 11,
      ),
      padding:
          EdgeInsets.all(
        compact ? 12 : 14,
      ),
      decoration:
          BoxDecoration(
        color:
            compact
                ? const Color(
                    0xFFFAFCFB,
                  )
                : _LaboratoryColors
                    .background,
        borderRadius:
            BorderRadius.circular(
          15,
        ),
        border:
            Border.all(
          color:
              _LaboratoryColors
                  .border,
        ),
      ),
      child:
          Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style:
                const TextStyle(
              color:
                  _LaboratoryColors.muted,
              fontSize: 9.5,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: 6,
          ),
          Text(
            value,
            style:
                TextStyle(
              color:
                  critical
                      ? const Color(
                          0xFFC62828,
                        )
                      : _LaboratoryColors
                          .text,
              fontSize:
                  emphasize
                      ? 19
                      : compact
                          ? 10
                          : 12.5,
              fontWeight:
                  emphasize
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

// ============================================================
// EMPTY RESULTS
// ============================================================

class _EmptyResults
    extends StatelessWidget {
  final bool hasSearch;
  final LaboratoryFilter filter;
  final VoidCallback? onClearSearch;
  final VoidCallback? onShowAll;

  const _EmptyResults({
    required this.hasSearch,
    required this.filter,
    this.onClearSearch,
    this.onShowAll,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final filtered =
        filter !=
            LaboratoryFilter.all;

    return Padding(
      padding:
          const EdgeInsets.fromLTRB(
        18,
        22,
        18,
        10,
      ),
      child:
          Container(
        width:
            double.infinity,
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
                _LaboratoryColors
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
                    _LaboratoryColors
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
                    _LaboratoryColors
                        .darkPrimary,
                size: 29,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Text(
              hasSearch
                  ? 'No matching results'
                  : filtered
                      ? 'No results in this filter'
                      : 'No laboratory results',
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                color:
                    _LaboratoryColors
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
              hasSearch
                  ? 'Try a different search term.'
                  : filtered
                      ? 'There are no laboratory results matching the selected filter.'
                      : 'Your laboratory results will appear here when they are recorded in your medical record.',
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                color:
                    _LaboratoryColors
                        .muted,
                fontSize: 11.5,
                height: 1.4,
                fontWeight:
                    FontWeight.w500,
              ),
            ),
            if (hasSearch &&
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
      ),
    );
  }
}

// ============================================================
// LOADING
// ============================================================

class _LoadingView
    extends StatelessWidget {
  final String message;

  const _LoadingView({
    required this.message,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          _LaboratoryColors
              .background,
      body:
          Center(
        child:
            Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            const CircularProgressIndicator(
              color:
                  _LaboratoryColors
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
                    _LaboratoryColors
                        .muted,
                fontSize: 11.5,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SIGNED OUT
// ============================================================

class _SignedOutView
    extends StatelessWidget {
  final VoidCallback? onBack;

  const _SignedOutView({
    this.onBack,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          _LaboratoryColors
              .background,
      appBar:
          AppBar(
        elevation: 0,
        backgroundColor:
            _LaboratoryColors
                .background,
        surfaceTintColor:
            _LaboratoryColors
                .background,
        leading:
            onBack == null
                ? null
                : IconButton(
                    onPressed:
                        onBack,
                    icon:
                        const Icon(
                      Icons
                          .arrow_back_rounded,
                    ),
                  ),
        title:
            const Text(
          'Laboratory',
          style:
              TextStyle(
            fontWeight:
                FontWeight.w900,
          ),
        ),
      ),
      body:
          Center(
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
                    _LaboratoryColors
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
                      _LaboratoryColors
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
                        _LaboratoryColors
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
                        _LaboratoryColors
                            .muted,
                    fontSize: 11.5,
                    height: 1.4,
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

// ============================================================
// ERROR
// ============================================================

class _ErrorView
    extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onBack;

  const _ErrorView({
    required this.message,
    this.onRetry,
    this.onBack,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          _LaboratoryColors
              .background,
      appBar:
          AppBar(
        elevation: 0,
        backgroundColor:
            _LaboratoryColors
                .background,
        surfaceTintColor:
            _LaboratoryColors
                .background,
        leading:
            onBack == null
                ? null
                : IconButton(
                    onPressed:
                        onBack,
                    icon:
                        const Icon(
                      Icons
                          .arrow_back_rounded,
                    ),
                  ),
        title:
            const Text(
          'Laboratory',
          style:
              TextStyle(
            fontWeight:
                FontWeight.w900,
          ),
        ),
      ),
      body:
          Center(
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
                    Color(0xFFC62828),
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
                      _LaboratoryColors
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
                      _LaboratoryColors
                          .muted,
                  fontSize: 11.5,
                  height: 1.4,
                ),
              ),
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
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      _LaboratoryColors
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
          ),
        ),
      ),
    );
  }
}

// ============================================================
// HELPERS
// ============================================================

bool _isAvailable(
  HealthLabResult result,
) {
  final status =
      result.status
          .trim()
          .toLowerCase()
          .replaceAll(
            ' ',
            '_',
          );

  return const {
    'final',
    'completed',
    'complete',
    'verified',
    'available',
    'released',
    'resulted',
  }.contains(status);
}

String _statusLabel(
  HealthLabResult result,
) {
  if (result.critical) {
    return 'Critical result';
  }

  final raw =
      result.status.trim();

  if (raw.isEmpty) {
    return result.value
            .trim()
            .isNotEmpty
        ? 'Available'
        : 'Pending';
  }

  switch (
      raw.toLowerCase()) {
    case 'final':
      return 'Final';

    case 'completed':
    case 'complete':
      return 'Completed';

    case 'verified':
      return 'Verified';

    case 'available':
      return 'Available';

    case 'preliminary':
      return 'Preliminary';

    case 'pending':
      return 'Pending';

    case 'in_progress':
    case 'in-progress':
      return 'In progress';

    case 'processing':
      return 'Processing';

    case 'ordered':
    case 'order':
      return 'Ordered';

    default:
      return _capitalizeWords(
        raw,
      );
  }
}

String _capitalizeWords(
  String value,
) {
  return value
      .split(
        RegExp(r'[_\-\s]+'),
      )
      .where(
        (part) =>
            part.trim().isNotEmpty,
      )
      .map(
        (part) =>
            '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
      )
      .join(' ');
}

String? _firstString(
  Map<String, dynamic> json,
  List<String> keys,
) {
  for (final key in keys) {
    final value =
        json[key];

    if (value == null) {
      continue;
    }

    final text =
        value.toString().trim();

    if (text.isNotEmpty) {
      return text;
    }
  }

  return null;
}

String _formatDate(
  Map<String, dynamic> json,
  List<String> keys,
) {
  final value =
      _firstString(
    json,
    keys,
  );

  if (value == null) {
    return '';
  }

  final date =
      DateTime.tryParse(
    value,
  )?.toLocal();

  if (date == null) {
    return value;
  }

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

  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

// ============================================================
// COLORS
// ============================================================

abstract final class _LaboratoryColors {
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
}