import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Shopora brand mark: pine icon box with a shopping-bag glyph and wordmark.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.iconScale = 1});

  /// Scales the icon box, glyph, radius, and gap proportionally.
  final double iconScale;

  @override
  Widget build(BuildContext context) {
    final double iconBoxSize = AppSizes.brandIconBox * iconScale;
    final double glyphSize = iconBoxSize * 0.5625;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconBoxSize,
          height: iconBoxSize,
          decoration: BoxDecoration(
            color: AppColors.pine,
            borderRadius: BorderRadius.circular(AppRadii.brandIcon * iconScale),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.shopping_bag_outlined,
            color: AppColors.brandIconGlyph,
            size: glyphSize,
          ),
        ),
        SizedBox(width: AppSpacing.brandMarkGap * iconScale),
        Text('Shopora', style: AppTextStyles.brandWordmark),
      ],
    );
  }
}
