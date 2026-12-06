import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/lib/core/widgets/app_button.dart';
import 'package:hargeisa_app/lib/core/widgets/app_text_field.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

import 'auth_controller.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// AUTH WIDGETS
/// ============================================================
///
/// Presentation layer only.
///
/// All actual authentication state/actions are delegated to
/// AuthController.
///
/// All user-facing text uses AppLocalization with safe
/// English fallbacks so the UI remains usable while translation
/// JSON files are being expanded.
/// ============================================================

// ============================================================
// BRAND HEADER
// ============================================================

class AuthBrandHeader extends StatelessWidget {
  const AuthBrandHeader({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Column(
      children: [
        Container(
          width: 88,
          height: 88,
          padding:
              const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(27),
            boxShadow: [
              BoxShadow(
                color:
                    Colors.black.withValues(
                  alpha: 0.07,
                ),
                blurRadius: 28,
                offset:
                    const Offset(0, 10),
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
                size: 45,
              );
            },
          ),
        ),
        const SizedBox(height: 17),
        Text(
          l10n.appName,
          textAlign: TextAlign.center,
          style:
              AppTextStyles.headingMedium
                  .copyWith(
            fontSize: 20,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          l10n.tagline,
          textAlign: TextAlign.center,
          style:
              AppTextStyles.bodySmallSecondary,
        ),
        const SizedBox(height: 14),
        Container(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color:
                AppColors.successLight,
            borderRadius:
                BorderRadius.circular(12),
            border: Border.all(
              color:
                  AppColors.borderGreen,
            ),
          ),
          child: Row(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              const Icon(
                Icons.verified_rounded,
                color:
                    AppColors.primaryGreen,
                size: 14,
              ),
              const SizedBox(width: 5),
              Text(
                l10n.t(
                  'home.trustedByCommunity',
                  fallback:
                      'Trusted by our community',
                ),
                style:
                    AppTextStyles
                        .labelSmall
                        .copyWith(
                  color:
                      AppColors.darkGreen,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================
// MODE SWITCHER
// ============================================================

class AuthModeSwitcher
    extends StatelessWidget {
  final AuthController controller;

  const AuthModeSwitcher({
    super.key,
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Container(
      height: 54,
      padding:
          const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color:
            AppColors.backgroundMuted,
        borderRadius:
            BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          Expanded(
            child: _modeButton(
              text: l10n.signIn,
              selected:
                  controller.isSignIn,
              onTap: () {
                controller.setMode(
                  AuthMode.signIn,
                );
              },
            ),
          ),
          Expanded(
            child: _modeButton(
              text: l10n.signUp,
              selected:
                  controller.isSignUp,
              onTap: () {
                controller.setMode(
                  AuthMode.signUp,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeButton({
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration:
            const Duration(
          milliseconds: 180,
        ),
        alignment:
            Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? Colors.white
              : Colors.transparent,
          borderRadius:
              BorderRadius.circular(13),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color:
                        Colors.black.withValues(
                      alpha: 0.05,
                    ),
                    blurRadius: 8,
                    offset:
                        const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          text,
          style:
              AppTextStyles.labelLarge
                  .copyWith(
            color: selected
                ? AppColors.darkGreen
                : AppColors.textSecondary,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// INTRO
// ============================================================

class AuthIntro extends StatelessWidget {
  final AuthController controller;

  const AuthIntro({
    super.key,
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          controller.isSignIn
              ? l10n.welcomeBack
              : l10n.createAccount,
          style:
              AppTextStyles.displaySmall,
        ),
        const SizedBox(height: 6),
        Text(
          controller.isSignIn
              ? l10n.t(
                  'auth.loginSubtitle',
                  fallback:
                      'Sign in to continue to your healthcare account.',
                )
              : l10n.t(
                  'auth.registerSubtitle',
                  fallback:
                      'Create your account to manage your care in one place.',
                ),
          style:
              AppTextStyles.bodyMediumSecondary,
        ),
      ],
    );
  }
}

// ============================================================
// SIGN IN FORM
// ============================================================

class SignInForm
    extends StatelessWidget {
  final AuthController controller;

  const SignInForm({
    super.key,
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        AppTextField(
          label: l10n.email,
          hint: l10n.t(
            'auth.emailHint',
            fallback:
                'name@example.com',
          ),
          keyboardType:
              TextInputType.emailAddress,
          textInputAction:
              TextInputAction.next,
          prefix: const Icon(
            Icons.alternate_email_rounded,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          onChanged:
              controller.setEmail,
        ),
        const SizedBox(height: 13),
        AppTextField(
          label: l10n.password,
          hint: l10n.t(
            'auth.passwordHint',
            fallback:
                'Enter your password',
          ),
          obscureText:
              controller.obscurePassword,
          textInputAction:
              TextInputAction.done,
          prefix: const Icon(
            Icons.lock_outline_rounded,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          suffix: Icon(
            controller.obscurePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color:
                AppColors.textSecondary,
            size: 20,
          ),
          onSuffixTap: controller
              .togglePasswordVisibility,
          onChanged:
              controller.setPassword,
        ),
        const SizedBox(height: 9),
        Align(
          alignment:
              AlignmentDirectional
                  .centerEnd,
          child: TextButton(
            onPressed: controller
                .requestPasswordReset,
            child: Text(
              l10n.forgotPassword,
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
    );
  }
}

// ============================================================
// SIGN UP FORM
// ============================================================

class SignUpForm
    extends StatelessWidget {
  final AuthController controller;

  const SignUpForm({
    super.key,
    required this.controller,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Column(
      children: [
        AppTextField(
          label: l10n.t('auth.receptionCode'),
          hint: l10n.t('auth.receptionCodeHint'),
          keyboardType:
              TextInputType.visiblePassword,
          textInputAction:
              TextInputAction.next,
          prefix: const Icon(
            Icons.verified_user_outlined,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          onChanged:
              controller.setReceptionCode,
        ),
        const SizedBox(height: 6),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            '${l10n.t('auth.receptionCodeHelp')} ${l10n.t('auth.noCodeYet')}',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
          ),
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: '${l10n.phoneNumber} (${l10n.t('common.optional')})',
          hint: l10n.t(
            'auth.phoneHint',
            fallback:
                '+252 63 ...',
          ),
          keyboardType:
              TextInputType.phone,
          textInputAction:
              TextInputAction.next,
          prefix: const Icon(
            Icons.phone_outlined,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          onChanged:
              controller.setPhone,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: l10n.email,
          hint: l10n.t(
            'auth.emailHint',
            fallback:
                'name@example.com',
          ),
          keyboardType:
              TextInputType.emailAddress,
          textInputAction:
              TextInputAction.next,
          prefix: const Icon(
            Icons.alternate_email_rounded,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          onChanged:
              controller.setEmail,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: l10n.password,
          hint: l10n.t(
            'auth.passwordCreateHint',
            fallback:
                'At least 8 characters',
          ),
          obscureText:
              controller.obscurePassword,
          textInputAction:
              TextInputAction.next,
          prefix: const Icon(
            Icons.lock_outline_rounded,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          suffix: Icon(
            controller.obscurePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color:
                AppColors.textSecondary,
            size: 20,
          ),
          onSuffixTap: controller
              .togglePasswordVisibility,
          onChanged:
              controller.setPassword,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: l10n.confirmPassword,
          hint: l10n.t(
            'auth.confirmPasswordHint',
            fallback:
                'Enter your password again',
          ),
          obscureText:
              controller
                  .obscureConfirmPassword,
          textInputAction:
              TextInputAction.done,
          prefix: const Icon(
            Icons.lock_reset_outlined,
            size: 20,
            color:
                AppColors.textSecondary,
          ),
          suffix: Icon(
            controller
                    .obscureConfirmPassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color:
                AppColors.textSecondary,
            size: 20,
          ),
          onSuffixTap: controller
              .toggleConfirmPasswordVisibility,
          onChanged: controller
              .setConfirmPassword,
        ),
      ],
    );
  }
}

// ============================================================
// SUBMIT BUTTON
// ============================================================

class AuthSubmitButton
    extends StatelessWidget {
  final AuthController controller;
  final VoidCallback onPressed;

  const AuthSubmitButton({
    super.key,
    required this.controller,
    required this.onPressed,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return AppButton(
      label: controller.isSignIn
          ? l10n.signIn
          : l10n.createAccount,
      onPressed: onPressed,
      loading:
          controller.isLoading,
      size:
          AppButtonSize.large,
      icon: Icon(
        controller.isSignIn
            ? Icons.login_rounded
            : Icons.person_add_alt_1_rounded,
        size: 19,
      ),
    );
  }
}

// ============================================================
// DIVIDER
// ============================================================

class AuthDivider
    extends StatelessWidget {
  const AuthDivider({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Row(
      children: [
        const Expanded(
          child: Divider(
            color:
                AppColors.divider,
          ),
        ),
        Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 11,
          ),
          child: Text(
            l10n.t(
              'common.or',
              fallback: 'OR',
            ),
            style:
                AppTextStyles
                    .captionSmall,
          ),
        ),
        const Expanded(
          child: Divider(
            color:
                AppColors.divider,
          ),
        ),
      ],
    );
  }
}

// ============================================================
// GUEST BUTTON
// ============================================================

class ContinueGuestButton
    extends StatelessWidget {
  final AuthController controller;
  final VoidCallback? onGuest;

  const ContinueGuestButton({
    super.key,
    required this.controller,
    this.onGuest,
  });

  void _continueAsGuest() {
    controller.continueAsGuest();
    onGuest?.call();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return AppButton(
      label: l10n.t(
        'auth.continueAsGuest',
        fallback:
            'Continue as Guest',
      ),
      onPressed:
          _continueAsGuest,
      variant:
          AppButtonVariant.outline,
      icon: const Icon(
        Icons.explore_outlined,
        size: 18,
      ),
    );
  }
}

// ============================================================
// SECURITY NOTE
// ============================================================

class AuthSecurityNote
    extends StatelessWidget {
  const AuthSecurityNote({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:
            AppColors.successLight,
        borderRadius:
            BorderRadius.circular(15),
        border: Border.all(
          color:
              AppColors.borderGreen,
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.shield_outlined,
            color:
                AppColors.primaryGreen,
            size: 19,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              l10n.t(
                'auth.securityNote',
                fallback:
                    'Your account helps you securely access your appointments and health information.',
              ),
              style:
                  AppTextStyles
                      .bodySmallSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ERROR MESSAGE
// ============================================================

class AuthErrorMessage
    extends StatelessWidget {
  final String message;

  const AuthErrorMessage({
    super.key,
    required this.message,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return _MessageBox(
      icon:
          Icons.error_outline_rounded,
      message: message,
      color:
          AppColors.emergencyRed,
      background:
          AppColors.lightRed,
    );
  }
}

// ============================================================
// SUCCESS MESSAGE
// ============================================================

class AuthSuccessMessage
    extends StatelessWidget {
  final String message;

  const AuthSuccessMessage({
    super.key,
    required this.message,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return _MessageBox(
      icon:
          Icons.check_circle_outline_rounded,
      message: message,
      color:
          AppColors.primaryGreen,
      background:
          AppColors.successLight,
    );
  }
}

// ============================================================
// MESSAGE BOX
// ============================================================

class _MessageBox
    extends StatelessWidget {
  final IconData icon;
  final String message;
  final Color color;
  final Color background;

  const _MessageBox({
    required this.icon,
    required this.message,
    required this.color,
    required this.background,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color: color.withValues(
            alpha: 0.12,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style:
                  AppTextStyles.bodySmall
                      .copyWith(
                color: color,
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
// LANGUAGE BUTTON
// ============================================================

class AuthLanguageButton
    extends StatelessWidget {
  const AuthLanguageButton({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final l10n = context.l10n;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius:
            BorderRadius.circular(13),
        child: Container(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(13),
            border: Border.all(
              color: AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              const Icon(
                Icons.language_rounded,
                color:
                    AppColors.darkGreen,
                size: 17,
              ),
              const SizedBox(width: 5),
              Text(
                l10n.language,
                style:
                    AppTextStyles.labelSmall
                        .copyWith(
                  color:
                      AppColors.darkGreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}