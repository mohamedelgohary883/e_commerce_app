import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_quantity_selector.dart';
import 'package:flutter/material.dart';

/// Sticky ivory action bar with quantity stepper and add-to-cart button.
class ProductDetailsBottomBar extends StatelessWidget {
  const ProductDetailsBottomBar({
    super.key,
    required this.quantity,
    required this.canDecrease,
    required this.canIncrease,
    required this.inStock,
    required this.onDecrease,
    required this.onIncrease,
    required this.onAddToCart,
  });

  final int quantity;
  final bool canDecrease;
  final bool canIncrease;
  final bool inStock;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.ivory,
        border: Border(
          top: BorderSide(color: AppColors.line, width: AppSizes.borderWidth),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
            vertical: AppSpacing.detailBottomBarVerticalPadding,
          ),
          child: Row(
            children: [
              ProductDetailsQuantitySelector(
                quantity: quantity,
                canDecrease: canDecrease,
                canIncrease: canIncrease,
                onDecrease: onDecrease,
                onIncrease: onIncrease,
              ),
              const SizedBox(width: AppSpacing.detailBottomBarGap),
              Expanded(
                child: SizedBox(
                  height: AppSizes.buttonMinHeight,
                  child: ElevatedButton(
                    onPressed: inStock ? onAddToCart : null,
                    child: Text(inStock ? 'Add to cart' : 'Out of stock'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
