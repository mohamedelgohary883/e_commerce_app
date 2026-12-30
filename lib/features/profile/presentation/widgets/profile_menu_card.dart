import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// White rounded menu card with hairline separators between rows.
class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({super.key, required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final double dividerIndent =
        AppSpacing.profileMenuHorizontalPadding +
        AppSizes.profileMenuIconSize +
        AppSpacing.profileMenuIconGap;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.profile),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            for (int index = 0; index < rows.length; index++) ...[
              if (index > 0)
                Divider(
                  height: AppSizes.borderWidth,
                  thickness: AppSizes.borderWidth,
                  indent: dividerIndent,
                  color: AppColors.line,
                ),
              rows[index],
            ],
          ],
        ),
      ),
    );
  }
}
