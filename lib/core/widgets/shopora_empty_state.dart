import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

/// Centered empty-state block with a mint icon circle and emerald action.
class ShoporaEmptyState extends StatelessWidget {
  const ShoporaEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pageHorizontal,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSpacing.emptyCircleSize,
              height: AppSpacing.emptyCircleSize,
              decoration: const BoxDecoration(
                color: AppColors.mint,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: AppSpacing.emptyIconSize,
                color: AppColors.pine,
              ),
            ),
            const SizedBox(height: AppSpacing.emptyTitleGap),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.sectionHeading,
            ),
            const SizedBox(height: AppSpacing.emptyMessageGap),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.muted,
            ),
            const SizedBox(height: AppSpacing.emptyActionGap),
            CustomButton(onPressed: onAction, text: actionLabel),
          ],
        ),
      ),
    );
  }
}
