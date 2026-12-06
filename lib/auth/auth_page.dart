import 'package:flutter/material.dart';
import 'package:hargeisa_app/auth/auth_service.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/lib/core/localization/language_switcher.dart';
import 'package:hargeisa_app/profile/app_services.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';
import 'package:provider/provider.dart';

import 'auth_controller.dart';
import 'auth_widgets.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// AUTH PAGE
/// ============================================================
///
/// Single modern authentication experience.
///
/// Supports:
/// - Sign in
/// - Sign up
/// - Full name
/// - Phone
/// - Email
/// - Password
/// - Confirm password
/// - Forgot password
/// - Continue as guest
/// - English / Somali / Arabic
/// - RTL
/// - API-ready authentication
///
/// The page owns orchestration/state.
/// UI components live in auth_widgets.dart.
/// ============================================================

class AuthPage extends StatefulWidget {
  final AuthService? authService;
  final VoidCallback? onAuthenticated;
  final VoidCallback? onGuest;

  const AuthPage({
    super.key,
    this.authService,
    this.onAuthenticated,
    this.onGuest,
  });

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late final AuthController _controller;

  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

@override
  void initState() {
    super.initState();

    _controller = AuthController(
      authService: widget.authService ?? AppServices.authService,
    );

    _controller.addListener(

      _onControllerChanged,
    );
  }

  @override
  void dispose() {
    _controller.removeListener(
      _onControllerChanged,
    );

    _controller.dispose();

    super.dispose();
  }

  void _onControllerChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthController>.value(
      value: _controller,
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: AppColors.background,
            resizeToAvoidBottomInset: true,
            body: SafeArea(
              child: Stack(
                children: [
                  _buildBackground(),
                  _buildContent(),
                  _buildLanguageButton(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================================
  // BACKGROUND
  // ==========================================================

  Widget _buildBackground() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: -110,
              right: -100,
              child: _glowCircle(
                260,
                AppColors.primaryGreen.withValues(
                  alpha: 0.07,
                ),
              ),
            ),
            Positioned(
              top: 160,
              left: -140,
              child: _glowCircle(
                240,
                AppColors.primaryGreen.withValues(
                  alpha: 0.035,
                ),
              ),
            ),
            Positioned(
              bottom: -120,
              right: -90,
              child: _glowCircle(
                250,
                AppColors.darkGreen.withValues(
                  alpha: 0.045,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glowCircle(
    double size,
    Color color,
  ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  // ==========================================================
  // LANGUAGE
  // ==========================================================

  Widget _buildLanguageButton() {
    return Positioned(
      top: 12,
      right: 18,
      child: const LanguageSwitcher(
        compact: true,
      ),
    );
  }

  // ==========================================================
  // CONTENT
  // ==========================================================

  Widget _buildContent() {
    return LayoutBuilder(
      builder: (
        context,
        constraints,
      ) {
        final isWide =
            constraints.maxWidth >= 850;

        if (isWide) {
          return _buildWideLayout();
        }

        return _buildMobileLayout();
      },
    );
  }

  // ==========================================================
  // MOBILE
  // ==========================================================

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      physics:
          const BouncingScrollPhysics(),
      padding:
          const EdgeInsets.fromLTRB(
        18,
        26,
        18,
        25,
      ),
      child: Column(
        children: [
          const AuthBrandHeader(),
          const SizedBox(height: 25),
          _buildAuthCard(
            maxWidth: 520,
          ),
          const SizedBox(height: 20),
          const AuthSecurityNote(),
          const SizedBox(height: 18),
          _buildFooter(),
        ],
      ),
    );
  }

  // ==========================================================
  // DESKTOP / WEB
  // ==========================================================

  Widget _buildWideLayout() {
    return Center(
      child: SingleChildScrollView(
        physics:
            const BouncingScrollPhysics(),
        padding:
            const EdgeInsets.fromLTRB(
          40,
          50,
          40,
          40,
        ),
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(
            maxWidth: 1080,
          ),
          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.only(
                    right: 55,
                  ),
                  child:
                      _buildDesktopBrandSide(),
                ),
              ),
              SizedBox(
                width: 470,
                child: Column(
                  children: [
                    _buildAuthCard(
                      maxWidth: 470,
                    ),
                    const SizedBox(
                      height: 17,
                    ),
                    const AuthSecurityNote(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // DESKTOP BRAND
  // ==========================================================

  Widget _buildDesktopBrandSide() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Container(
          width: 85,
          height: 85,
          padding:
              const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: 0.06,
                ),
                blurRadius: 25,
                offset:
                    const Offset(0, 9),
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
                color:
                    AppColors.primaryGreen,
                size: 44,
              );
            },
          ),
        ),
        const SizedBox(height: 26),
        Text(
          l10n.appName,
          style:
              AppTextStyles.displayLarge
                  .copyWith(
            fontSize: 34,
          ),
        ),
        const SizedBox(height: 9),
        Text(
          l10n.tagline,
          style:
              AppTextStyles.bodyLargeSecondary,
        ),
        const SizedBox(height: 30),
        _desktopFeature(
          Icons.calendar_month_rounded,
          l10n.bookAppointment,
          l10n.t(
            'auth.desktopAppointmentsDescription',
            fallback:
                'Manage your hospital appointments easily.',
          ),
        ),
        const SizedBox(height: 12),
        _desktopFeature(
          Icons.favorite_rounded,
          l10n.health,
          l10n.t(
            'auth.desktopHealthDescription',
            fallback:
                'Access your personal health information.',
          ),
        ),
        const SizedBox(height: 12),
        _desktopFeature(
          Icons.notifications_rounded,
          l10n.inbox,
          l10n.t(
            'auth.desktopNotificationsDescription',
            fallback:
                'Stay informed about your care.',
          ),
        ),
      ],
    );
  }

  Widget _desktopFeature(
    IconData icon,
    String title,
    String description,
  ) {
    return Container(
      padding:
          const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white.withValues(
          alpha: 0.78,
        ),
        borderRadius:
            BorderRadius.circular(17),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color:
                  AppColors.successLight,
              borderRadius:
                  BorderRadius.circular(
                13,
              ),
            ),
            child: Icon(
              icon,
              color:
                  AppColors.primaryGreen,
              size: 21,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      AppTextStyles.titleSmall,
                ),
                const SizedBox(height: 3),
                Text(
                  description,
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

  // ==========================================================
  // AUTH CARD
  // ==========================================================

  Widget _buildAuthCard({
    required double maxWidth,
  }) {
    return Center(
      child: ConstrainedBox(
        constraints:
            BoxConstraints(
          maxWidth: maxWidth,
        ),
        child: Container(
          padding:
              const EdgeInsets.all(19),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(28),
            border: Border.all(
              color: AppColors.border,
            ),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.black.withValues(
                  alpha: 0.055,
                ),
                blurRadius: 30,
                offset:
                    const Offset(0, 12),
              ),
            ],
          ),
          child: _buildAuthForm(),
        ),
      ),
    );
  }

  // ==========================================================
  // AUTH FORM
  // ==========================================================

  Widget _buildAuthForm() {
    final controller = _controller;

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        AuthModeSwitcher(
          controller: controller,
        ),
        const SizedBox(height: 24),
        AuthIntro(
          controller: controller,
        ),
        const SizedBox(height: 19),

        if (controller.errorMessage != null) ...[
          AuthErrorMessage(
            message:
                controller.errorMessage!,
          ),
          const SizedBox(height: 12),
        ],

        if (controller.successMessage != null) ...[
          AuthSuccessMessage(
            message:
                controller.successMessage!,
          ),
          const SizedBox(height: 12),
        ],

        Form(
          key: _formKey,
          child: AnimatedSwitcher(
            duration:
                const Duration(
              milliseconds: 220,
            ),
            transitionBuilder: (
              child,
              animation,
            ) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                    begin:
                        const Offset(
                      0.03,
                      0,
                    ),
                    end:
                        Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve:
                          Curves.easeOut,
                    ),
                  ),
                  child: child,
                ),
              );
            },
            child: controller.isSignIn
                ? SignInForm(
                    key:
                        const ValueKey(
                      'sign-in',
                    ),
                    controller:
                        controller,
                  )
                : SignUpForm(
                    key:
                        const ValueKey(
                      'sign-up',
                    ),
                    controller:
                        controller,
                  ),
          ),
        ),

        const SizedBox(height: 17),

        AuthSubmitButton(
          controller:
              controller,
          onPressed:
              _submit,
        ),

        const SizedBox(height: 16),

        const AuthDivider(),

        const SizedBox(height: 15),

        ContinueGuestButton(
          controller:
              controller,
          onGuest:
              widget.onGuest,
        ),

        const SizedBox(height: 17),

        _buildModeFooter(),
      ],
    );
  }

  // ==========================================================
  // MODE FOOTER
  // ==========================================================

  Widget _buildModeFooter() {
    final l10n = context.l10n;

    return Center(
      child: Wrap(
        alignment:
            WrapAlignment.center,
        crossAxisAlignment:
            WrapCrossAlignment.center,
        children: [
          Text(
            _controller.isSignIn
                ? l10n.dontHaveAccount
                : l10n.alreadyHaveAccount,
            style:
                AppTextStyles
                    .captionMedium,
          ),
          GestureDetector(
            onTap:
                _controller.toggleMode,
            child: Padding(
              padding:
                  const EdgeInsetsDirectional
                      .only(
                start: 4,
              ),
              child: Text(
                _controller.isSignIn
                    ? l10n.signUp
                    : l10n.signIn,
                style:
                    AppTextStyles
                        .labelMedium
                        .copyWith(
                  color:
                      AppColors.primaryGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // SUBMIT
  // ==========================================================

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    _controller.languageCode = context.l10n.languageCode;
if (!(_formKey.currentState?.validate() ?? false)) {
  return;
}

    final success =
        await _controller.submit();

    if (!mounted) {
      return;
    }

    if (success &&
        _controller.isAuthenticated) {
      widget.onAuthenticated?.call();
    }
  }

  // ==========================================================
  // FOOTER
  // ==========================================================

  Widget _buildFooter() {
    final l10n = context.l10n;

    return Column(
      children: [
        Text(
          l10n.appName,
          style:
              AppTextStyles.labelSmall
                  .copyWith(
            color:
                AppColors.darkGreen,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.t(
            'common.copyright',
            params: {
              'year': DateTime.now().year,
            },
            fallback:
                '© ${DateTime.now().year}',
          ),
          style:
              AppTextStyles.captionSmall,
        ),
      ],
    );
  }
}
