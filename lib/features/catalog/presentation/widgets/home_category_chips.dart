import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/catalog/presentation/product_categories.dart';
import 'package:flutter/material.dart';

/// Real category filters; `selectedCategory` is the normalized cubit key.
class HomeCategoryChips extends StatelessWidget {
  const HomeCategoryChips({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.homeChipGap,
      runSpacing: AppSpacing.homeChipGap,
      children: [
        _CategoryChip(
          label: 'All',
          selected: selectedCategory == null,
          onTap: () => onSelected(null),
        ),
        for (final String name in categories)
          _CategoryChip(
            label: name,
            selected: selectedCategory == normalizeCategory(name),
            onTap: () => onSelected(name),
          ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = selected ? AppColors.pine : AppColors.card;
    final Color foregroundColor = selected ? AppColors.card : AppColors.ink;
    final Color borderColor = selected ? AppColors.pine : AppColors.line;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: backgroundColor,
        shape: StadiumBorder(
          side: BorderSide(color: borderColor, width: AppSizes.borderWidth),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Container(
            height: AppSizes.categoryChipHeight,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.categoryChipHorizontalPadding,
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
          ),
        ),
      ),
    );
  }
}
