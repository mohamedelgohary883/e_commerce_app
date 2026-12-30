import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/money.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter/material.dart';

/// Category, name, rating, price, description, and stock/color details.
class ProductDetailsInfo extends StatelessWidget {
  const ProductDetailsInfo({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    final String category = productModel.categories.isEmpty
        ? ''
        : productModel.categories.first.trim();
    final String name = productModel.name?.trim() ?? '';
    final String description = productModel.description?.trim() ?? '';
    final double price = productModel.price ?? 0;
    final double discount = productModel.discountPercentage;
    final double? originalPrice = discount > 0 && discount < 100
        ? price / (1 - discount / 100)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (category.isNotEmpty) ...[
          Text(category.toUpperCase(), style: AppTextStyles.eyebrow),
          const SizedBox(height: AppSpacing.detailCategoryToNameGap),
        ],
        if (name.isNotEmpty) ...[
          Text(name, style: AppTextStyles.productDetailName),
          const SizedBox(height: AppSpacing.detailNameToRatingGap),
        ],
        if (productModel.rating > 0) ...[
          _RatingLine(productModel: productModel),
          const SizedBox(height: AppSpacing.detailRatingToPriceGap),
        ],
        _PriceLine(price: price, originalPrice: originalPrice),
        if (description.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.detailDescriptionTopGap),
          Text(description, style: AppTextStyles.muted.copyWith(height: 1.55)),
        ],
        const SizedBox(height: AppSpacing.detailMetaTopGap),
        Text(_metaText(productModel), style: _metaStyle),
      ],
    );
  }
}

class _RatingLine extends StatelessWidget {
  const _RatingLine({required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    final int reviews = productModel.reviewsCount;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.star_rounded,
          size: AppSizes.productDetailRatingIconSize,
          color: AppColors.gold,
        ),
        const SizedBox(width: AppSpacing.detailRatingGap),
        Text(
          productModel.rating.toStringAsFixed(1),
          style: AppTextStyles.label.copyWith(color: AppColors.pine),
        ),
        if (reviews > 0) ...[
          const SizedBox(width: AppSpacing.detailRatingGap),
          Text(
            '($reviews ${reviews == 1 ? 'review' : 'reviews'})',
            style: AppTextStyles.body.copyWith(color: AppColors.muted),
          ),
        ],
      ],
    );
  }
}

class _PriceLine extends StatelessWidget {
  const _PriceLine({required this.price, required this.originalPrice});

  final double price;
  final double? originalPrice;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.detailPriceGap,
      runSpacing: AppSpacing.detailRatingGap,
      children: [
        Text(formatMoney(price), style: _priceStyle),
        if (originalPrice != null)
          Text(formatMoney(originalPrice!), style: _oldPriceStyle),
      ],
    );
  }
}

String _metaText(ProductModel productModel) {
  final List<String> parts = [
    productModel.stock > 0 ? 'In stock' : 'Out of stock',
  ];
  final String color = productModel.color?.trim() ?? '';
  if (color.isNotEmpty) parts.add('Color: $color');
  return parts.join(' · ');
}

TextStyle get _priceStyle => TextStyle(
  fontFamily: AppTextStyles.fontFamilyBody,
  fontSize: 22,
  height: 1.25,
  fontWeight: FontWeight.w700,
  color: AppColors.pine,
);

TextStyle get _oldPriceStyle => TextStyle(
  fontFamily: AppTextStyles.fontFamilyBody,
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: AppColors.muted,
  decoration: TextDecoration.lineThrough,
  decorationColor: AppColors.muted,
);

TextStyle get _metaStyle => TextStyle(
  fontFamily: AppTextStyles.fontFamilyBody,
  fontSize: 13,
  height: 1.5,
  fontWeight: FontWeight.w600,
  color: AppColors.ink,
);
