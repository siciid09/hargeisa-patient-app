import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

enum AppButtonVariant {
  primary,
  secondary,
  outline,
  danger,
  text,
}

enum AppButtonSize {
  small,
  medium,
  large,
}

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  final Widget? icon;
  final AppButtonVariant variant;
  final AppButtonSize size;

  final bool loading;
  final bool fullWidth;

  final double? width;
  final double? height;

  final BorderRadius? borderRadius;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.loading = false,
    this.fullWidth = true,
    this.width,
    this.height,
    this.borderRadius,
  });

  bool get _enabled =>
      onPressed != null && !loading;

  @override
  Widget build(BuildContext context) {
    final dimensions = _dimensions();

    final child = loading
        ? SizedBox(
            width: dimensions.loaderSize,
            height: dimensions.loaderSize,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation<Color>(
                _foregroundColor(),
              ),
            ),
          )
        : Row(
            mainAxisSize: fullWidth
                ? MainAxisSize.max
                : MainAxisSize.min,
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                icon!,
                SizedBox(width: dimensions.iconGap),
              ],
              Text(
                label,
                style: AppTextStyles.buttonMedium.copyWith(
                  color: _foregroundColor(),
                  fontSize: dimensions.fontSize,
                ),
              ),
            ],
          );

    return SizedBox(
      width: width ?? (fullWidth ? double.infinity : null),
      height: height ?? dimensions.height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _enabled ? onPressed : null,
          borderRadius:
              borderRadius ??
              BorderRadius.circular(dimensions.radius),
          child: Ink(
            decoration: BoxDecoration(
              color: _backgroundColor(),
              borderRadius:
                  borderRadius ??
                  BorderRadius.circular(dimensions.radius),
              border: _border(),
            ),
            child: Center(
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  Color _backgroundColor() {
    switch (variant) {
      case AppButtonVariant.primary:
        return _enabled
            ? AppColors.primaryGreen
            : AppColors.backgroundMuted;

      case AppButtonVariant.secondary:
        return _enabled
            ? AppColors.successLight
            : AppColors.backgroundMuted;

      case AppButtonVariant.outline:
      case AppButtonVariant.text:
        return AppColors.transparent;

      case AppButtonVariant.danger:
        return _enabled
            ? AppColors.emergencyRed
            : AppColors.backgroundMuted;
    }
  }

  Color _foregroundColor() {
    if (!_enabled) {
      return AppColors.textDisabled;
    }

    switch (variant) {
      case AppButtonVariant.primary:
        return AppColors.white;

      case AppButtonVariant.secondary:
        return AppColors.darkGreen;

      case AppButtonVariant.outline:
        return AppColors.darkGreen;

      case AppButtonVariant.danger:
        return AppColors.white;

      case AppButtonVariant.text:
        return AppColors.darkGreen;
    }
  }

  Border? _border() {
    if (variant == AppButtonVariant.outline) {
      return Border.all(
        color: _enabled
            ? AppColors.borderGreen
            : AppColors.border,
      );
    }

    if (variant == AppButtonVariant.danger &&
        !_enabled) {
      return Border.all(
        color: AppColors.border,
      );
    }

    return null;
  }

  _ButtonDimensions _dimensions() {
    switch (size) {
      case AppButtonSize.small:
        return const _ButtonDimensions(
          height: 40,
          radius: 12,
          fontSize: 9.5,
          loaderSize: 16,
          iconGap: 6,
        );

      case AppButtonSize.medium:
        return const _ButtonDimensions(
          height: 48,
          radius: 15,
          fontSize: 11,
          loaderSize: 18,
          iconGap: 7,
        );

      case AppButtonSize.large:
        return const _ButtonDimensions(
          height: 56,
          radius: 17,
          fontSize: 13,
          loaderSize: 20,
          iconGap: 8,
        );
    }
  }
}

class _ButtonDimensions {
  final double height;
  final double radius;
  final double fontSize;
  final double loaderSize;
  final double iconGap;

  const _ButtonDimensions({
    required this.height,
    required this.radius,
    required this.fontSize,
    required this.loaderSize,
    required this.iconGap,
  });
}