import 'package:flutter/material.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

class LoadingView extends StatelessWidget {
  final String? message;

  final bool fullScreen;
  final double indicatorSize;

  const LoadingView({
    super.key,
    this.message,
    this.fullScreen = false,
    this.indicatorSize = 32,
  });

  @override
  Widget build(BuildContext context) {
    final content = Center(
      child: Padding(
        padding:
            const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: indicatorSize,
              height: indicatorSize,
              child:
                  const CircularProgressIndicator(
                strokeWidth: 3,
                color:
                    AppColors.primaryGreen,
              ),
            ),

            if (message != null &&
                message!.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text(
                message!,
                textAlign:
                    TextAlign.center,
                style: AppTextStyles.bodyMediumSecondary,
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