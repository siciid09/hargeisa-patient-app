import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/profile/app_services.dart';
import 'package:hargeisa_app/lib/core/routing/app_router.dart';
import 'package:hargeisa_app/lib/core/widgets/error_view.dart';
import 'package:hargeisa_app/lib/core/widgets/loading_view.dart';
import 'package:hargeisa_app/theme/app_colors.dart';

import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/patient/patient_screens.dart';

import 'home_controller.dart';
import 'home_widgets.dart';

class HomePage extends StatefulWidget {
  final ApiClient? apiClient;
  final AuthService? authService;

  final void Function({String? action})? onOpenAppointments;
  final void Function({String? action})? onOpenDoctors;
  final void Function({String? action})? onOpenDepartments;
  final VoidCallback? onOpenNotifications;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenHealth;
  final VoidCallback? onOpenLaboratory;
  final VoidCallback? onOpenMedications;
  final VoidCallback? onOpenBilling;

  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  const HomePage({
    super.key,
    this.apiClient,
    this.authService,
    this.onOpenAppointments,
    this.onOpenDoctors,
    this.onOpenDepartments,
    this.onOpenNotifications,
    this.onOpenProfile,
    this.onOpenHealth,
    this.onOpenLaboratory,
    this.onOpenMedications,
    this.onOpenBilling,
    this.onLogin,
    this.onRegister,
  });

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {
  late final HomeController _controller;

  @override
  void initState() {
    super.initState();

    _controller = HomeController(
      apiClient:
          widget.apiClient ?? AppServices.apiClient,
      authService:
          widget.authService ?? AppServices.authService,
    );

    _controller.addListener(
      _onChanged,
    );

    _controller.initialize();
  }

  @override
  void dispose() {
    _controller.removeListener(
      _onChanged,
    );

    _controller.dispose();

    super.dispose();
  }

  void _onChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    if (_controller.isLoading &&
        _controller.departments.isEmpty) {
      return const LoadingView(
        fullScreen: true,
        message:
            'Loading hospital information...',
      );
    }

    return Scaffold(
      backgroundColor:
          AppColors.background,
      body: RefreshIndicator(
        color:
            AppColors.primaryGreen,
        onRefresh:
            _controller.refresh,
        child: CustomScrollView(
          physics:
              const AlwaysScrollableScrollPhysics(
            parent:
                BouncingScrollPhysics(),
          ),
          slivers: [
            SliverToBoxAdapter(
              child:
                  _buildHeader(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildHero(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildQuickActions(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildAppointment(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildDepartments(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildEmergency(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildHealth(),
            ),
            SliverToBoxAdapter(
              child:
                  _buildAuthCard(),
            ),
            if (_controller.hasError)
              SliverToBoxAdapter(
                child:
                    _buildErrorOverlay(),
              ),
            const SliverToBoxAdapter(
              child:
                  SizedBox(height: 35),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return HomeHeader(
      hospitalName:
          _controller.hospitalName ??
          'Hargeisa Group Hospital',
      tagline:
          _controller.tagline ??
          'Caring for a Healthier Somaliland',
      notificationCount: 0,
      onSearch: () {
        _showComingSoon(
          'Hospital search',
        );
      },
      onNotifications:
          widget.onOpenNotifications,
    );
  }

  Widget _buildHero() {
    return HomeHero(
      image:
          _controller.heroImage ??
          '',
      label:
          'YOUR HEALTH, OUR PRIORITY',
      title:
          _controller.heroTitle ??
          'Quality Healthcare\nFor A Brighter\nTomorrow',
      subtitle:
          _controller.heroSubtitle ??
          'Expert Care  •  Modern Facilities  •  A Healthier Somaliland',
      onBookAppointment: () =>
          widget.onOpenAppointments?.call(action: 'book'),
    );
  }

  Widget _buildQuickActions() {
    return HomeQuickActions(
      actions:
          _controller.quickActions,
      onTap:
          _handleQuickAction,
    );
  }

  void _handleQuickAction(
    HomeQuickAction action,
  ) {
    switch (action.type) {
      case 'appointment':
        widget.onOpenAppointments?.call(action: 'book');
        return;

      case 'doctors':
        widget.onOpenDoctors?.call(action: 'view_all');
        return;

      case 'departments':
        widget.onOpenDepartments?.call(action: 'view_all');
        return;

      case 'emergency':
        _callEmergency();
        return;

      default:
        _showComingSoon(
          action.title.replaceAll(
            '\n',
            ' ',
          ),
        );
    }
  }

  Widget _buildAppointment() {
    return UpcomingAppointmentCard(
      appointment:
          _controller.upcomingAppointment,
      onViewAll: () =>
          widget.onOpenAppointments?.call(),
      onDetails: () =>
          widget.onOpenAppointments?.call(),
    );
  }

  Widget _buildDepartments() {
    return HomeDepartmentsSection(
      departments:
          _controller.departments,
      onSeeAll: () =>
          widget.onOpenDepartments?.call(action: 'view_all'),
      onDepartmentTap:
          (department) {
        widget.onOpenDepartments?.call(action: department.id);
      },
    );
  }

  Widget _buildEmergency() {
    return HomeEmergencyBanner(
      title:
          _controller.emergencyTitle ??
          '24/7 Emergency Services',
      subtitle:
          _controller.emergencySubtitle ??
          'We are always here when you need us.',
      phone: _controller.emergencyPhone ?? '',
      image:
          '',
      onCall:
          _callEmergency,
      onDetails: () {
        _showComingSoon(
          'Emergency information',
        );
      },
    );
  }

  Widget _buildHealth() {
    return HomeHealthSection(
      onViewAll: widget.onOpenHealth,
      onRecords: widget.onOpenHealth,
      onResults: widget.onOpenLaboratory,
      onPrescriptions: widget.onOpenMedications,
      onBilling: widget.onOpenBilling,
    );
  }

  Widget _buildAuthCard() {
    return HomeAuthCard(
      patientName:
          _controller.isAuthenticated
              ? _controller.patientName
              : null,
      onLogin:
          widget.onLogin ??
          () {
            AppRouter.goToAuth(
              context,
            );
          },
      onRegister:
          widget.onRegister ??
          () {
            AppRouter.goToAuth(
              context,
            );
          },
    );
  }

  void _callEmergency() {
    _showEmergencyDialog();
  }

  void _showEmergencyDialog() {
    showDialog<void>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(
            l10n.t('emergency.title'),
            style: const TextStyle(
              fontWeight:
                  FontWeight.w900,
            ),
          ),
          content: Text(
            '${l10n.t('ambulance.callFirst')}\n$hospitalPhone',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },
              child: Text(
                l10n.t('common.close'),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
                Navigator.of(this.context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AmbulanceRequestPage(
                      apiClient: AppServices.apiClient,
                    ),
                  ),
                );
              },
              child: Text(
                l10n.t('ambulance.title'),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );

                callHospital(this.context);
              },
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    AppColors
                        .emergencyRed,
              ),
              child: Text(
                l10n.t('appointments.callHospital'),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildErrorOverlay() {
    return ErrorView(
      message:
          _controller.errorMessage,
      onRetry:
          _controller.refresh,
    );
  }

  void _showComingSoon(
    String title,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(title),
          behavior:
              SnackBarBehavior.floating,
        ),
      );
  }
}
