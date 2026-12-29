import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Visual-only home search field; filtering is not wired yet.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.inputMinHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.homeSearchHorizontalPadding,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.input),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: AppSizes.searchIconSize,
            color: AppColors.ink,
          ),
          const SizedBox(width: AppSpacing.homeSearchIconGap),
          Expanded(
            child: Text(
              'Search accessories',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.muted,
            ),
          ),
        ],
      ),
    );
  }
}
