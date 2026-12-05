import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/widgets/app_button.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

class ErrorView extends StatelessWidget {
  final String title;
  final String? message;

  final IconData icon;

  final String retryText;
  final VoidCallback? onRetry;

  final bool fullScreen;

  const ErrorView({
    super.key,
    this.title = 'Something went wrong',
    this.message =
        'We could not load this information. Please try again.',
    this.icon = Icons.error_outline_rounded,
    this.retryText = 'Try Again',
    this.onRetry,
    this.fullScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final content = Center(
      child: Padding(
        padding:
            const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration:
                  const BoxDecoration(
                color:
                    AppColors.lightRed,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color:
                    AppColors.emergencyRed,
                size: 39,
              ),
            ),

            const SizedBox(height: 17),

            Text(
              title,
              textAlign:
                  TextAlign.center,
              style:
                  AppTextStyles.headingSmall,
            ),

            if (message != null &&
                message!.isNotEmpty) ...[
              const SizedBox(height: 7),

              Text(
                message!,
                textAlign:
                    TextAlign.center,
                style:
                    AppTextStyles.bodySmallSecondary,
              ),
            ],

            if (onRetry != null) ...[
              const SizedBox(height: 18),

              AppButton(
                label: retryText,
                onPressed: onRetry,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 17,
                ),
                size:
                    AppButtonSize.small,
                fullWidth: false,
                width: 150,
              ),
            ],
          ],
        ),
      ),
    );

    if (fullScreen) {
      return Scaffold(
        backgroundColor:
            AppColors.background,
        body: SafeArea(
          child: content,
        ),
      );
    }

    return content;
  }
}