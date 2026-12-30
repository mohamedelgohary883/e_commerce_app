import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/money.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/presentation/widgets/cart_quantity_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Flat white cart line card: thumbnail, name, unit price, stepper, remove.
class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key, required this.item});

  final CartItem item;

  void _openDetails(BuildContext context) {
    final String? id = item.product.id?.trim();
    if (id == null || id.isEmpty) return;
    context.push('/product_details_view/$id');
  }

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    final String imageUrl = product.coverPictureUrl?.trim() ?? '';
    final String name = product.name?.trim() ?? '';
    final double price = product.price ?? 0;
    final Widget placeholder = ColoredBox(
      color: AppColors.imagePlaceholder,
    );

    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        side: BorderSide(
          color: AppColors.line,
          width: AppSizes.borderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openDetails(context),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.cartCardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.cartThumbnail),
                child: SizedBox.square(
                  dimension: AppSizes.cartItemImageSize,
                  child: imageUrl.isEmpty
                      ? placeholder
                      : CachedNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => placeholder,
                          errorWidget: (context, url, error) => placeholder,
                        ),
                ),
              ),
              const SizedBox(width: AppSpacing.cartItemImageGap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.label,
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              context.read<CartCubit>().removeFromCart(product),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.gold,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            minimumSize: const Size(0, 28),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            textStyle: TextStyle(
                              fontFamily: AppTextStyles.fontFamilyBody,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.gold,
                            ),
                          ),
                          child: const Text('Remove'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.cartItemNameToPriceGap),
                    Text(
                      formatMoney(price),
                      style: AppTextStyles.price,
                    ),
                    const SizedBox(
                      height: AppSpacing.cartItemPriceToStepperGap,
                    ),
                    CartQuantityStepper(
                      quantity: item.quantity,
                      canDecrease: item.quantity > 1,
                      onDecrease: () =>
                          context.read<CartCubit>().decreaseQuantity(product),
                      onIncrease: () =>
                          context.read<CartCubit>().increaseQuantity(product),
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
