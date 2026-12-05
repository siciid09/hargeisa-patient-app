import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

class AppCard extends StatelessWidget {
  final Widget child;

  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  final Color? color;
  final BorderRadius? borderRadius;
  final Border? border;

  final List<BoxShadow>? boxShadow;

  final VoidCallback? onTap;

  final Clip clipBehavior;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin = EdgeInsets.zero,
    this.color,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.onTap,
    this.clipBehavior = Clip.none,
  });

  @override
  Widget build(BuildContext context) {
    final radius =
        borderRadius ??
        BorderRadius.circular(20);

    final decoration = BoxDecoration(
      color: color ?? AppColors.surface,
      borderRadius: radius,
      border:
          border ??
          const Border.fromBorderSide(
            BorderSide(
              color: AppColors.border,
            ),
          ),
      boxShadow:
          boxShadow ??
          [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: 0.025,
              ),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
    );

    final content = Container(
      margin: margin,
      padding: padding,
      decoration: decoration,
      clipBehavior: clipBehavior,
      child: child,
    );

    if (onTap == null) {
      return content;
    }

    return Padding(
      padding: margin,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Ink(
            decoration: decoration.copyWith(
              color:
                  color ?? AppColors.surface,
            ),
            child: Padding(
              padding: padding,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}