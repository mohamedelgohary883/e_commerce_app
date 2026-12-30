import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter/material.dart';

/// Rounded product image with placeholder/error color and optional discount.
class ProductDetailsImageHeader extends StatelessWidget {
  const ProductDetailsImageHeader({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    final String imageUrl = productModel.coverPictureUrl?.trim() ?? '';
    final Widget placeholder = ColoredBox(
      color: AppColors.imagePlaceholder,
    );

    return AspectRatio(
      aspectRatio: AppSizes.productDetailImageAspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.productDetailImage),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageUrl.isEmpty)
              placeholder
            else
              CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => placeholder,
                errorWidget: (context, url, error) => placeholder,
              ),
            if (productModel.discountPercentage > 0)
              Positioned(
                top: AppSpacing.detailBadgeInset,
                left: AppSpacing.detailBadgeInset,
                child: _DiscountBadge(
                  discountPercentage: productModel.discountPercentage,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DiscountBadge extends StatelessWidget {
  const _DiscountBadge({required this.discountPercentage});

  final double discountPercentage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.detailBadgeHorizontalPadding,
        vertical: AppSpacing.detailBadgeVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: AppColors.pineSurface,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Text(
        '-${_formatDiscount(discountPercentage)}%',
        style: TextStyle(
          fontFamily: AppTextStyles.fontFamilyBody,
          fontSize: 12,
          height: 1.3,
          fontWeight: FontWeight.w600,
          color: AppColors.onPine,
        ),
      ),
    );
  }
}

String _formatDiscount(double discount) {
  if (discount == discount.roundToDouble()) {
    return discount.toInt().toString();
  }
  return discount.toStringAsFixed(1);
}
