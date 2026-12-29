import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Visual-only category chips; `All` stays selected until filtering lands.
class HomeCategoryChips extends StatelessWidget {
  const HomeCategoryChips({super.key, this.categories = const []});

  final List<String> categories;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.homeChipGap,
      runSpacing: AppSpacing.homeChipGap,
      children: [
        const _CategoryChip(label: 'All', selected: true),
        for (final String name in categories) _CategoryChip(label: name),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = selected ? AppColors.pine : AppColors.card;
    final Color foregroundColor = selected ? AppColors.card : AppColors.ink;

    return Container(
      height: AppSizes.categoryChipHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.categoryChipHorizontalPadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(
          color: selected ? AppColors.pine : AppColors.line,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTextStyles.label.copyWith(color: foregroundColor),
        ),
      ),
    );
  }
}
