import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;

  final VoidCallback? onAction;

  final Widget? leading;

  final EdgeInsetsGeometry padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
    this.leading,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.center,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 8),
          ],

          Expanded(
            child: Text(
              title,
              maxLines: 2,
              overflow:
                  TextOverflow.ellipsis,
              style:
                  AppTextStyles.headingMedium,
            ),
          ),

          if (actionText != null &&
              actionText!.isNotEmpty) ...[
            const SizedBox(width: 10),

            InkWell(
              onTap: onAction,
              borderRadius:
                  BorderRadius.circular(8),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 5,
                ),
                child: Row(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    Text(
                      actionText!,
                      style:
                          AppTextStyles.labelMedium
                              .copyWith(
                        color:
                            AppColors.primaryGreen,
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color:
                          AppColors.primaryGreen,
                      size: 14,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}