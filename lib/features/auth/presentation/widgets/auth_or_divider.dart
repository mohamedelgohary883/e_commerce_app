import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Horizontal divider with the centered "or" label.
class AuthOrDivider extends StatelessWidget {
  const AuthOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: AppColors.line,
            thickness: AppSizes.borderWidth,
            height: AppSizes.borderWidth,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.authDividerHorizontalGap,
          ),
          child: Text('or', style: AppTextStyles.muted),
        ),
        const Expanded(
          child: Divider(
            color: AppColors.line,
            thickness: AppSizes.borderWidth,
            height: AppSizes.borderWidth,
          ),
        ),
      ],
    );
  }
}
