import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// White bordered quantity stepper with 44dp minus/plus controls.
class ProductDetailsQuantitySelector extends StatelessWidget {
  const ProductDetailsQuantitySelector({
    super.key,
    required this.quantity,
    required this.canDecrease,
    required this.canIncrease,
    required this.onDecrease,
    required this.onIncrease,
  });

  final int quantity;
  final bool canDecrease;
  final bool canIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.buttonMinHeight,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.quantity),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QuantityButton(
            icon: Icons.remove,
            tooltip: 'Decrease quantity',
            onPressed: canDecrease ? onDecrease : null,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: AppSpacing.detailQuantityValueMinWidth,
            ),
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTextStyles.fontFamilyBody,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
                fontFeatures: const [FontFeature('tnum')],
              ),
            ),
          ),
          _QuantityButton(
            icon: Icons.add,
            tooltip: 'Increase quantity',
            onPressed: canIncrease ? onIncrease : null,
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null;
    return SizedBox.square(
      dimension: AppSizes.productDetailQuantityButtonSize,
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        icon: Icon(
          icon,
          size: AppSizes.productDetailQuantityIconSize,
          color: enabled
              ? AppColors.ink
              : AppColors.muted.withValues(alpha: 0.35),
        ),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(
          width: AppSizes.productDetailQuantityButtonSize,
          height: AppSizes.productDetailQuantityButtonSize,
        ),
        style: IconButton.styleFrom(
          shape: const CircleBorder(),
          fixedSize: const Size.square(
            AppSizes.productDetailQuantityButtonSize,
          ),
          minimumSize: const Size.square(
            AppSizes.productDetailQuantityButtonSize,
          ),
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    );
  }
}
