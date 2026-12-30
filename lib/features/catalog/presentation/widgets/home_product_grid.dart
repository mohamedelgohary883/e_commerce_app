import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';

/// Lazy two-column grid for the currently visible catalog products.
class HomeProductGrid extends StatelessWidget {
  const HomeProductGrid({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        0,
        AppSpacing.pageHorizontal,
        AppSpacing.pageBottom,
      ),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final double cardWidth =
              (constraints.crossAxisExtent - AppSpacing.productGridGap) / 2;
          final double cardHeight =
              AppSizes.borderWidth * 2 +
              (cardWidth - AppSizes.borderWidth * 2) /
                  AppSizes.productImageAspectRatio +
              AppSizes.productCardTextAreaHeight;

          return SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.productGridGap,
              crossAxisSpacing: AppSpacing.productGridGap,
              mainAxisExtent: cardHeight,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => ProductItem(productModel: products[index]),
              childCount: products.length,
            ),
          );
        },
      ),
    );
  }
}
