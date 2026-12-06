import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/profile/app_services.dart';

import 'package:hargeisa_app/patient/patient_screens.dart';
import 'health_controller.dart';
import 'health_widgets.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// HEALTH PAGE — PRODUCTION
/// ============================================================
///
/// - Uses the shared authenticated session.
/// - Shows a modern authentication gate while signed out.
/// - Never renders stale private health information after logout.
/// - Supports loading, retry, empty, loaded and refresh states.
/// - Uses only real data supplied by /patients/me/health.
/// ============================================================
class HealthPage extends StatefulWidget {
  final ApiClient? apiClient;
  final AuthService? authService;

  final VoidCallback? onLogin;
 final VoidCallback? onRegister;
final VoidCallback? onOpenMedications;
final VoidCallback? onOpenLaboratory;

  const HealthPage({
    super.key,
    this.apiClient,
    this.authService,
    this.onLogin,
    this.onRegister,
this.onOpenMedications,
this.onOpenLaboratory,
  });

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  static const Color _primaryGreen = Color(0xFF009E49);
  static const Color _darkGreen = Color(0xFF007A38);
  static const Color _lightGreen = Color(0xFFEAF7EF);
  static const Color _background = Color(0xFFF7FAF8);
  static const Color _darkText = Color(0xFF17212A);
  static const Color _secondaryText = Color(0xFF687780);

  late final HealthController _controller;

  @override
  void initState() {
    super.initState();

    _controller = HealthController(
      apiClient: widget.apiClient ?? AppServices.apiClient,
      authService: widget.authService ?? AppServices.authService,
    );

    _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        if (_controller.isCheckingAuth) {
          return const _HealthSessionLoadingPage();
        }

        if (!_controller.isAuthenticated) {
          return _buildSignedOutPage();
        }

        return _buildAuthenticatedPage();
      },
    );
  }

  Widget _buildAuthenticatedPage() {
    return Scaffold(
      backgroundColor: _background,
      body: RefreshIndicator(
        color: _primaryGreen,
        onRefresh: _controller.refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            HealthAppBar(
              onRefresh: (_controller.isLoading ||
                      _controller.isRefreshing)
                  ? null
                  : _controller.refresh,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  18,
                  8,
                  18,
                  30,
                ),
                child: _buildAuthenticatedBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthenticatedBody() {
    if (_controller.isLoading &&
        _controller.data == null) {
      return const HealthLoading();
    }

    if (_controller.notLinked && _controller.data == null) {
      return ListView(
        children: [
          NotLinkedCard(
            onLink: () async {
              final linked = await Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => LinkRecordPage(apiClient: AppServices.apiClient)),
              );
              if (linked == true) await _controller.load();
            },
          ),
        ],
      );
    }

    if (_controller.hasError &&
        _controller.data == null) {
      return HealthErrorState(
        message: _controller.errorMessage ??
            'Unable to load your health information.',
        onRetry: _controller.load,
      );
    }

    final health = _controller.data;

    if (health == null) {
      if (!_controller.hasLoaded) {
        return const HealthLoading();
      }

      return const HealthEmptyState(
        title: 'No health information',
        message:
            'There is no health information available for your account yet.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_controller.hasError) ...[
          _buildRefreshErrorStrip(),
          const SizedBox(height: 12),
        ],
        HealthContent(
          data: health,
          upcomingAppointment:
              _controller.upcomingAppointment,
          refreshing: _controller.isRefreshing,
          onRefresh: _controller.refresh,
onOpenMedications: widget.onOpenMedications,
onOpenLaboratory: widget.onOpenLaboratory,
        ),
      ],
    );
  }

  Widget _buildRefreshErrorStrip() {
    return Material(
      color: const Color(0xFFFFEEEE),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: _controller.refresh,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 10,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                color: Color(0xFFD71920),
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _controller.errorMessage ??
                      'Unable to refresh health information.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF7D2529),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.refresh_rounded,
                color: Color(0xFFD71920),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSignedOutPage() {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: _buildGuestHeader(),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  18,
                  20,
                  28,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildAuthHero(),
                    const SizedBox(height: 22),
                    _buildAuthCard(),
                    const SizedBox(height: 18),
                    _buildPrivacyNotice(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuestHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        13,
        18,
        8,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            padding: const EdgeInsets.all(3),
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
              errorBuilder: (_, __, ___) {
                return const Icon(
                  Icons.local_hospital_rounded,
                  color: _primaryGreen,
                  size: 25,
                );
              },
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Text(
              'My Health',
              style: TextStyle(
                color: _darkText,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        22,
        28,
        22,
        27,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _darkGreen,
            _primaryGreen,
          ],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: _primaryGreen.withValues(
              alpha: 0.18,
            ),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(
                  alpha: 0.20,
                ),
              ),
            ),
            child: const Icon(
              Icons.health_and_safety_rounded,
              color: Colors.white,
              size: 39,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Your health record,\nsecurely in one place.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              height: 1.16,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.35,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Sign in to view your hospital health information, medications, results, visits and clinical records.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Row(
            children: [
              _AuthFeatureIcon(
                icon: Icons.lock_outline_rounded,
              ),
              SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Private & secure access',
                      style: TextStyle(
                        color: _darkText,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Your medical information is available only after authentication.',
                      style: TextStyle(
                        color: _secondaryText,
                        fontSize: 9,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 49,
            child: ElevatedButton.icon(
              onPressed: _openLogin,
              icon: const Icon(
                Icons.login_rounded,
                size: 18,
              ),
              label: const Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: _primaryGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 49,
            child: OutlinedButton.icon(
              onPressed: _openRegister,
              icon: const Icon(
                Icons.person_add_alt_1_rounded,
                size: 18,
              ),
              label: const Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: _darkGreen,
                side: const BorderSide(
                  color: Color(0xFFDCE9E1),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyNotice() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: _lightGreen,
        borderRadius: BorderRadius.circular(17),
      ),
      child: const Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.shield_outlined,
            color: _darkGreen,
            size: 19,
          ),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'For your privacy, health data is cleared from this screen immediately when you sign out.',
              style: TextStyle(
                color: _darkGreen,
                fontSize: 8.7,
                height: 1.45,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openLogin() async {
    if (widget.onLogin != null) {
      widget.onLogin!();
      return;
    }

    await Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/auth');

    if (mounted) {
      await _controller.syncAfterAuthNavigation();
    }
  }

  Future<void> _openRegister() async {
    if (widget.onRegister != null) {
      widget.onRegister!();
      return;
    }

    await Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/auth');

    if (mounted) {
      await _controller.syncAfterAuthNavigation();
    }
  }
}

class _AuthFeatureIcon extends StatelessWidget {
  final IconData icon;

  const _AuthFeatureIcon({
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7EF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: const Color(0xFF007A38),
        size: 21,
      ),
    );
  }
}

class _HealthSessionLoadingPage extends StatelessWidget {
  const _HealthSessionLoadingPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF7FAF8),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 34,
                height: 34,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: Color(0xFF009E49),
                ),
              ),
              SizedBox(height: 14),
              Text(
                'Checking your secure session...',
                style: TextStyle(
                  color: Color(0xFF687780),
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
