import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/related_products.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Horizontal row of compact related product cards from the loaded catalog.
class RelatedProductsSection extends StatelessWidget {
  const RelatedProductsSection({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is! ProductSuccess) return const SizedBox.shrink();
        final List<ProductModel> related = selectRelatedProducts(
          current: product,
          catalog: state.products,
        );
        if (related.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.detailRelatedTopGap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('You may also like', style: AppTextStyles.sectionHeading),
              const SizedBox(height: 12),
              SizedBox(
                height: AppSizes.relatedCardHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: related.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: AppSpacing.relatedCardGap),
                  itemBuilder: (context, index) {
                    final ProductModel item = related[index];
                    return SizedBox(
                      width: AppSizes.relatedCardWidth,
                      child: ProductItem(
                        key: ValueKey<String>('related-${item.id ?? index}'),
                        productModel: item,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
