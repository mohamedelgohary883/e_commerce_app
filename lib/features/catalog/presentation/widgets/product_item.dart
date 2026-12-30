import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/money.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_add_button.dart';
import 'package:e_commerce_app/features/favorites/presentation/widgets/favorite_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    const double heartInset =
        AppSpacing.productCardInset -
        (AppSizes.iconTouchTarget - AppSizes.visualChip) / 2;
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
                          ColoredBox(color: AppColors.imagePlaceholder),
                      errorWidget: (context, url, error) => ColoredBox(
                        color: AppColors.imagePlaceholder,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                    Positioned(
                      top: heartInset,
                      right: heartInset,
                      child: FavoriteToggleButton(
                        productId: productModel.id ?? '',
                        productName: productModel.name ?? '',
                        visualSize: AppSizes.visualChip,
                        iconSize: AppSizes.productHeartIconSize,
                        backgroundColor: AppColors.ivory,
                      ),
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
                            formatMoney(productModel.price ?? 0),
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
                      child: ProductAddButton(
                        productName: productModel.name ?? '',
                        onAdd: () =>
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
