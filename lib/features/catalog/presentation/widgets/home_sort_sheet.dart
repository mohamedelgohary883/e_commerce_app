import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:flutter/material.dart';

const double _sheetTopRadius = 24;
const double _handleWidth = 40;
const double _handleHeight = 4;
const double _optionHeight = 52;

/// Opens the Shopora sort sheet and returns the picked option, if any.
Future<ProductSort?> showHomeSortSheet({
  required BuildContext context,
  required ProductSort selected,
}) {
  return showModalBottomSheet<ProductSort>(
    context: context,
    backgroundColor: AppColors.card,
    elevation: 0,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(_sheetTopRadius),
      ),
    ),
    builder: (sheetContext) => HomeSortSheet(selected: selected),
  );
}

/// Design-styled single-choice sort sheet.
class HomeSortSheet extends StatelessWidget {
  const HomeSortSheet({super.key, required this.selected});

  final ProductSort selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: _handleWidth,
              height: _handleHeight,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 0, 10),
              child: Row(
                children: [
                  const Expanded(
                    child: Text('Sort by', style: AppTextStyles.sectionHeading),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Close sort options',
                    icon: const Icon(Icons.close_rounded, size: 20),
                    color: AppColors.ink,
                    padding: EdgeInsets.zero,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.ivory,
                      fixedSize: const Size.square(36),
                      minimumSize: const Size.square(36),
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: const CircleBorder(
                        side: BorderSide(
                          color: AppColors.line,
                          width: AppSizes.borderWidth,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            for (final ProductSort option in ProductSort.values)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _SortOptionTile(
                  option: option,
                  selected: option == selected,
                  onTap: () => Navigator.of(context).pop(option),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SortOptionTile extends StatelessWidget {
  const _SortOptionTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final ProductSort option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.mint : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.input),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: _optionHeight,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.homeSearchHorizontalPadding,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      option.label,
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamilyBody,
                        fontSize: 14,
                        height: 1.4,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: selected ? AppColors.pine : AppColors.ink,
                      ),
                    ),
                  ),
                  if (selected)
                    const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: AppColors.pine,
                    )
                  else
                    const SizedBox.square(dimension: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
