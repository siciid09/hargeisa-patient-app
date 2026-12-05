import 'package:flutter/material.dart';

import 'app_button.dart';
import 'package:flutter/material.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

class EmptyView extends StatelessWidget {
  final String title;
  final String? message;

  final IconData icon;

  final String? actionText;
  final VoidCallback? onAction;

  final double iconSize;

  const EmptyView({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox_outlined,
    this.actionText,
    this.onAction,
    this.iconSize = 36,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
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
          AppColors.lightGreen,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color:
                    AppColors.primaryGreen,
                size: iconSize,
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

            if (actionText != null &&
                actionText!.isNotEmpty &&
                onAction != null) ...[
              const SizedBox(height: 18),

              AppButton(
                label: actionText!,
                onPressed: onAction,
                size: AppButtonSize.small,
                fullWidth: false,
                width: 160,
              ),
            ],
          ],
        ),
      ),
    );
  }
}