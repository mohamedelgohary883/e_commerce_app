import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/favorites/presentation/widgets/favorite_toggle_button.dart';
import 'package:flutter/material.dart';

/// Detail header row: 44dp circular back and optional persisted favorite heart.
class ProductDetailsTopBar extends StatelessWidget {
  const ProductDetailsTopBar({
    super.key,
    required this.onBack,
    this.favoriteProductId,
    this.favoriteProductName = '',
  });

  final VoidCallback onBack;
  final String? favoriteProductId;
  final String favoriteProductName;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.productDetailCircleSize,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _BackButton(onPressed: onBack),
          if (favoriteProductId != null)
            FavoriteToggleButton(
              productId: favoriteProductId!,
              productName: favoriteProductName,
              visualSize: AppSizes.productDetailCircleSize,
              iconSize: AppSizes.productDetailHeartIconSize,
              backgroundColor: AppColors.card,
              border: Border.all(
                color: AppColors.line,
                width: AppSizes.borderWidth,
              ),
            ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.card,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: IconButton(
        onPressed: onPressed,
        tooltip: 'Back',
        icon: const Icon(
          Icons.arrow_back_ios_new,
          size: 18,
          color: AppColors.ink,
        ),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(
          width: AppSizes.productDetailCircleSize,
          height: AppSizes.productDetailCircleSize,
        ),
        style: IconButton.styleFrom(
          shape: const CircleBorder(),
          fixedSize: const Size.square(AppSizes.productDetailCircleSize),
          minimumSize: const Size.square(AppSizes.productDetailCircleSize),
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    );
  }
}
