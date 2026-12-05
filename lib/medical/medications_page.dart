import 'package:flutter/material.dart';

import 'medications_controller.dart';
import 'medications_models.dart';
import 'medications_widgets.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// MEDICATIONS PAGE — PRODUCTION
/// ============================================================
///
/// Responsibilities:
/// - Own the medications screen lifecycle.
/// - Connect the page to MedicationsController.
/// - React to controller state changes.
/// - Render loading, error, empty and loaded states.
/// - Support pull-to-refresh.
/// - Never create fake medication/prescription records.
/// - Keep API/business logic outside the page.
/// - Work with the authenticated patient's real medication data.
///
/// Data source:
///   GET /patients/me/health
///
/// Medication records are read from the authenticated patient's
/// health overview returned by the backend.
///
/// Expected supporting files:
///   medications_controller.dart
///   medications_models.dart
///   medications_widgets.dart
///
/// ============================================================

class MedicationsPage extends StatefulWidget {
  /// Optional controller injection makes the page easy to test
  /// and keeps the page independent from dependency construction.
  final MedicationsController? controller;

  /// Optional callback for navigation back to the previous screen.
  final VoidCallback? onBack;

  const MedicationsPage({
    super.key,
    this.controller,
    this.onBack,
  });

  @override
  State<MedicationsPage> createState() => _MedicationsPageState();
}

class _MedicationsPageState extends State<MedicationsPage> {
  late final MedicationsController _controller;

  bool _ownsController = false;

  @override
  void initState() {
    super.initState();

    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = MedicationsController();
      _ownsController = true;
    }

    _controller.addListener(_onControllerChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _initialize();
      }
    });
  }

  Future<void> _initialize() async {
    try {
      await _controller.initialize();
    } catch (_) {
      // The controller owns the actual error state.
      // The page must not display or invent an error here.
    }
  }

  void _onControllerChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);

    if (_ownsController) {
      _controller.dispose();
    }

    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      await _controller.refresh();
    } catch (_) {
      // Controller owns refresh error handling.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _MedicationPageColors.background,
      body: SafeArea(
        bottom: false,
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_controller.isCheckingAuth) {
      return const MedicationSessionLoading();
    }

    if (!_controller.isAuthenticated) {
      return MedicationSignedOutView(
        onLogin: _controller.load,
      );
    }

    if (_controller.isLoading && !_controller.hasData) {
      return const MedicationLoadingView();
    }

    if (_controller.hasError && !_controller.hasData) {
      return MedicationErrorView(
        message: _controller.errorMessage ??
            'Unable to load your medications.',
        onRetry: _controller.load,
      );
    }

    if (!_controller.hasData) {
      return MedicationEmptyView(
        onRefresh: _refresh,
      );
    }

    return _buildLoadedView(context);
  }

  Widget _buildLoadedView(BuildContext context) {
    final MedicationsData data = _controller.data!;

    final currentMedications =
        data.activeMedications;

    final previousMedications =
        data.previousMedications;

    final totalMedications =
        currentMedications.length +
        previousMedications.length;

    final asNeededCount =
        currentMedications
            .where(
              (medication) =>
                  medication.asNeeded,
            )
            .length;

    final withRefillsCount =
        currentMedications
            .where(
              (medication) =>
                  (medication.refillsAllowed ?? 0) > 0,
            )
            .length;

    return RefreshIndicator(
      color: _MedicationPageColors.primaryGreen,
      backgroundColor: Colors.white,
      onRefresh: _refresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          MedicationAppBar(
            title: 'Medications',
            onBack: widget.onBack,
            onRefresh: _refresh,
          ),

          SliverToBoxAdapter(
            child: MedicationOverview(
              active: currentMedications.length,
              previous: previousMedications.length,
              total: totalMedications,
              asNeeded: asNeededCount,
              withRefills: withRefillsCount,
            ),
          ),

          if (_controller.isLoading)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  18,
                  0,
                  18,
                  8,
                ),
                child: MedicationRefreshingIndicator(),
              ),
            ),

          if (_controller.hasError)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  18,
                  0,
                  18,
                  8,
                ),
                child: MedicationInlineError(
                  message: _controller.errorMessage ??
                      'Some medication information could not be refreshed.',
                ),
              ),
            ),

          /// ====================================================
          /// CURRENT MEDICATIONS
          /// ====================================================

          if (currentMedications.isNotEmpty)
            SliverToBoxAdapter(
              child: MedicationSectionHeader(
                title: 'Current medications',
                count: currentMedications.length,
              ),
            ),

          if (currentMedications.isNotEmpty)
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final medication =
                      currentMedications[index];

                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      18,
                      index == 0 ? 0 : 7,
                      18,
                      index ==
                              currentMedications.length - 1
                          ? 18
                          : 7,
                    ),
                    child: MedicationCard(
                      medication: medication,
                      onTap: () =>
                          _openMedicationDetails(
                        context,
                        medication,
                      ),
                    ),
                  );
                },
                childCount:
                    currentMedications.length,
              ),
            ),

          /// ====================================================
          /// NO CURRENT MEDICATIONS
          /// ====================================================

          if (currentMedications.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  18,
                  4,
                  18,
                  18,
                ),
                child:
                    MedicationNoCurrentMedicationCard(),
              ),
            ),

          /// ====================================================
          /// MEDICATION HISTORY
          /// ====================================================

          if (previousMedications.isNotEmpty)
            SliverToBoxAdapter(
              child: MedicationSectionHeader(
                title: 'Medication history',
                count: previousMedications.length,
              ),
            ),

          if (previousMedications.isNotEmpty)
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final medication =
                      previousMedications[index];

                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      18,
                      index == 0 ? 0 : 7,
                      18,
                      index ==
                              previousMedications.length - 1
                          ? 18
                          : 7,
                    ),
                    child: MedicationHistoryCard(
                      medication: medication,
                      onTap: () =>
                          _openMedicationDetails(
                        context,
                        medication,
                      ),
                    ),
                  );
                },
                childCount:
                    previousMedications.length,
              ),
            ),

          if (previousMedications.isEmpty &&
              currentMedications.isNotEmpty)
            const SliverToBoxAdapter(
              child: SizedBox(height: 8),
            ),

          /// ====================================================
          /// SAFETY NOTICE
          /// ====================================================

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                18,
                8,
                18,
                36,
              ),
              child: MedicationSafetyNotice(),
            ),
          ),
        ],
      ),
    );
  }

  void _openMedicationDetails(
    BuildContext context,
    HealthMedication medication,
  ) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return MedicationDetailsSheet(
          medication: medication,
        );
      },
    );
  }
}

/// ============================================================
/// PAGE COLORS
/// ============================================================

class _MedicationPageColors {
  static const Color primaryGreen =
      Color(0xFF009E49);

  static const Color darkGreen =
      Color(0xFF007A38);

  static const Color background =
      Color(0xFFF7FAF8);
}