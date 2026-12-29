import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// Detail header row: 44dp white circular back and visual-only heart.
class ProductDetailsTopBar extends StatelessWidget {
  const ProductDetailsTopBar({
    super.key,
    required this.onBack,
    this.showFavorite = false,
  });

  final VoidCallback onBack;
  final bool showFavorite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.productDetailCircleSize,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _BackButton(onPressed: onBack),
          if (showFavorite) const _FavoriteMark(),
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

/// Visual-only heart until favorites logic is implemented in a later batch.
class _FavoriteMark extends StatelessWidget {
  const _FavoriteMark();

  @override
  Widget build(BuildContext context) {
    return const ExcludeSemantics(
      child: SizedBox.square(
        dimension: AppSizes.productDetailCircleSize,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.card,
            shape: BoxShape.circle,
            border: Border.fromBorderSide(
              BorderSide(color: AppColors.line, width: AppSizes.borderWidth),
            ),
          ),
          child: Center(
            child: Icon(
              Icons.favorite_border,
              size: AppSizes.productDetailHeartIconSize,
              color: AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}
