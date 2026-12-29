import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: () => context.push('/product_details_view/${productModel.id}'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: AppSizes.productImageAspectRatio,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: productModel.coverPictureUrl ?? '',
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          const ColoredBox(color: AppColors.imagePlaceholder),
                      errorWidget: (context, url, error) => const ColoredBox(
                        color: AppColors.imagePlaceholder,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                    const Positioned(
                      top: AppSpacing.productCardInset,
                      right: AppSpacing.productCardInset,
                      child: _HeartChip(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.productCardInset,
                        AppSpacing.productCardInset,
                        AppSpacing.productCardInset +
                            AppSizes.visualChip +
                            AppSpacing.productCardAddGap,
                        AppSpacing.productCardInset,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productModel.name ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.productName,
                          ),
                          Text(
                            '\$${productModel.price?.toStringAsFixed(2) ?? '0.00'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.price,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: AppSpacing.productCardAddTargetInset,
                      bottom: AppSpacing.productCardAddTargetInset,
                      child: _AddToCartButton(
                        productName: productModel.name ?? '',
                        onPressed: () =>
                            context.read<CartCubit>().addToCart(productModel),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeartChip extends StatelessWidget {
  const _HeartChip();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: AppSizes.visualChip,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.ivory,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(
            Icons.favorite_border,
            size: AppSizes.productHeartIconSize,
            color: AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  const _AddToCartButton({required this.productName, required this.onPressed});

  final String productName;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final String semanticLabel = productName.isEmpty
        ? 'Add to cart'
        : 'Add $productName to cart';

    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: const SizedBox.square(
          dimension: AppSizes.iconTouchTarget,
          child: Center(
            child: SizedBox.square(
              dimension: AppSizes.visualChip,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.mint,
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadii.addButton),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.add,
                    size: AppSizes.productAddIconSize,
                    color: AppColors.pine,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
