import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';

/// Lazy two-column grid for the currently visible catalog products.
class HomeProductGrid extends StatelessWidget {
  const HomeProductGrid({
    super.key,
    required this.products,
    this.animate = false,
  });

  final List<ProductModel> products;

  /// Staggers a one-time fade/slide when the grid first loads.
  final bool animate;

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
            delegate: SliverChildBuilderDelegate((context, index) {
              final ProductModel product = products[index];
              final Widget item = ProductItem(
                key: ValueKey<String>('product-${product.id ?? index}'),
                productModel: product,
              );
              if (!animate) return item;
              return _GridEntrance(index: index, child: item);
            }, childCount: products.length),
          );
        },
      ),
    );
  }
}

class _GridEntrance extends StatelessWidget {
  const _GridEntrance({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (reduceMotion(context)) return child;
    final int row = index ~/ 2;
    final double start = (row.clamp(0, 5) * 0.06).toDouble();
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 300),
      curve: Interval(start, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 10 * (1 - value)),
          child: child,
        ),
      ),
    );
  }
}
