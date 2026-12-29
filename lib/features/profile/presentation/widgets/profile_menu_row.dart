import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// White bordered 56dp profile row with leading icon and muted chevron.
class ProfileMenuRow extends StatelessWidget {
  const ProfileMenuRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(
          color: AppColors.line,
          width: AppSizes.borderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppSpacing.profileMenuRowHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.profileMenuHorizontalPadding,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: AppSizes.profileMenuIconSize,
                  color: AppColors.pine,
                ),
                const SizedBox(width: AppSpacing.profileMenuIconGap),
                Expanded(child: Text(label, style: AppTextStyles.label)),
                const Icon(
                  Icons.chevron_right,
                  size: AppSizes.profileMenuIconSize,
                  color: AppColors.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
