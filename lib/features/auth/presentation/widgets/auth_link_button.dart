import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Quiet text action with a 48dp touch target.
class AuthLinkButton extends StatelessWidget {
  const AuthLinkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.underline = false,
    this.alignment = Alignment.center,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final bool underline;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final Color resolvedColor = color ?? AppColors.pine;
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: resolvedColor,
        alignment: alignment,
        minimumSize: const Size.square(AppSizes.textButtonTarget),
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
      child: Text(
        label,
        style: AppTextStyles.label.copyWith(
          color: resolvedColor,
          decoration: underline ? TextDecoration.underline : null,
          decorationColor: resolvedColor,
        ),
      ),
    );
  }
}
