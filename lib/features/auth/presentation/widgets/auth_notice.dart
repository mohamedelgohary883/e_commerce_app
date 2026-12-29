import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Inline confirmation message for auth actions.
class AuthNotice extends StatelessWidget {
  const AuthNotice({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.authNoticePadding),
      decoration: BoxDecoration(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(AppRadii.input),
      ),
      child: Text(
        message,
        style: AppTextStyles.body.copyWith(color: AppColors.pine),
      ),
    );
  }
}
