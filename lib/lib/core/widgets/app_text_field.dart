import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:hargeisa_app/theme/app_colors.dart';
import 'package:hargeisa_app/theme/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;

  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;

  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;

  final int maxLines;
  final int? maxLength;

  final Widget? prefix;
  final Widget? suffix;
  final VoidCallback? onSuffixTap;

  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;

  final FocusNode? focusNode;

  const AppTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.maxLength,
    this.prefix,
    this.suffix,
    this.onSuffixTap,
    this.onChanged,
    this.onTap,
    this.validator,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final decoration =
        InputDecoration(
      labelText: label,
      hintText: hint,
      helperText: helperText,
      errorText: errorText,

      prefixIcon: prefix == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(
                left: 13,
                right: 4,
              ),
              child: prefix,
            ),

      suffixIcon: suffix == null
          ? null
          : IconButton(
              onPressed: onSuffixTap,
              icon: suffix!,
              color: AppColors.textSecondary,
            ),

      filled: true,
      fillColor: enabled
          ? AppColors.surface
          : AppColors.backgroundSoft,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),

      hintStyle:
          AppTextStyles.bodyMediumSecondary,

      labelStyle:
          AppTextStyles.bodyMediumSecondary,

      floatingLabelStyle:
          const TextStyle(
        color: AppColors.primaryGreen,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),

      border: _border(
        AppColors.borderStrong,
      ),

      enabledBorder: _border(
        AppColors.border,
      ),

      focusedBorder: _border(
        AppColors.primaryGreen,
        width: 1.3,
      ),

      errorBorder: _border(
        AppColors.emergencyRed,
      ),

      focusedErrorBorder: _border(
        AppColors.emergencyRed,
        width: 1.3,
      ),

      errorStyle:
          const TextStyle(
        color: AppColors.emergencyRed,
        fontSize: 9,
        fontWeight: FontWeight.w600,
      ),

      counterStyle:
          AppTextStyles.captionSmall,
    );

    return TextFormField(
      controller: controller,
      focusNode: focusNode,

      enabled: enabled,
      readOnly: readOnly,
      autofocus: autofocus,

      obscureText: obscureText,

      keyboardType: keyboardType,
      textInputAction: textInputAction,

      maxLines: obscureText ? 1 : maxLines,
      maxLength: maxLength,

      onChanged: onChanged,
      onTap: onTap,

      validator: validator,

      style: AppTextStyles.bodyMedium,

      cursorColor:
          AppColors.primaryGreen,

      decoration: decoration,
    );
  }

  OutlineInputBorder _border(
    Color color, {
    double width = 1,
  }) {
    return OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(16),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }
}