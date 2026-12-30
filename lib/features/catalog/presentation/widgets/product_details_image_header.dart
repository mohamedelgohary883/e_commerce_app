import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter/material.dart';

/// Rounded product image gallery with swipeable pages, dot indicators, and an
/// optional discount badge. Single images have no dots or swipe affordance.
class ProductDetailsImageHeader extends StatefulWidget {
  const ProductDetailsImageHeader({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  State<ProductDetailsImageHeader> createState() =>
      _ProductDetailsImageHeaderState();
}

class _ProductDetailsImageHeaderState extends State<ProductDetailsImageHeader> {
  int _page = 0;

  @override
  void didUpdateWidget(covariant ProductDetailsImageHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productModel.id != widget.productModel.id) _page = 0;
  }

  @override
  Widget build(BuildContext context) {
    final List<String> images = widget.productModel.productPictures;
    final Widget placeholder = ColoredBox(color: AppColors.imagePlaceholder);
    final bool multiple = images.length > 1;
    final Widget gallery = multiple
        ? PageView.builder(
            key: ValueKey<String>('gallery-${widget.productModel.id ?? ''}'),
            itemCount: images.length,
            onPageChanged: (index) => setState(() => _page = index),
            itemBuilder: (context, index) => _GalleryImage(
              key: ValueKey<String>('gallery-page-$index'),
              url: images[index],
              placeholder: placeholder,
            ),
          )
        : _GalleryImage(
            url: images.isEmpty ? '' : images.first,
            placeholder: placeholder,
          );

    return AspectRatio(
      aspectRatio: AppSizes.productDetailImageAspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.productDetailImage),
        child: Stack(
          fit: StackFit.expand,
          children: [
            gallery,
            if (multiple)
              Positioned(
                left: 0,
                right: 0,
                bottom: AppSpacing.detailGalleryDotsInset,
                child: Center(
                  child: _GalleryDots(
                    count: images.length,
                    activeIndex: _page.clamp(0, images.length - 1),
                  ),
                ),
              ),
            if (widget.productModel.discountPercentage > 0)
              Positioned(
                top: AppSpacing.detailBadgeInset,
                left: AppSpacing.detailBadgeInset,
                child: _DiscountBadge(
                  discountPercentage: widget.productModel.discountPercentage,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GalleryImage extends StatelessWidget {
  const _GalleryImage({
    super.key,
    required this.url,
    required this.placeholder,
  });

  final String url;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return placeholder;
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      placeholder: (context, _) => placeholder,
      errorWidget: (context, _, _) => placeholder,
    );
  }
}

class _GalleryDots extends StatelessWidget {
  const _GalleryDots({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final Duration duration = reduceMotion(context)
        ? Duration.zero
        : const Duration(milliseconds: 180);
    return Semantics(
      label: 'Image ${activeIndex + 1} of $count',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.card.withValues(alpha: 0.86),
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: Border.all(
            color: AppColors.line.withValues(alpha: 0.6),
            width: AppSizes.borderWidth,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < count; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              AnimatedContainer(
                duration: duration,
                width: i == activeIndex ? 18 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == activeIndex
                      ? AppColors.pine
                      : AppColors.muted.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
              ),
            ],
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
