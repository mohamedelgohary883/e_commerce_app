import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_gate.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_bottom_bar.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_image_header.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_info.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_top_bar.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/related_products_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsViewBody extends StatefulWidget {
  const ProductDetailsViewBody({
    super.key,
    required this.productModel,
    required this.onBack,
  });

  final ProductModel productModel;
  final VoidCallback onBack;

  @override
  State<ProductDetailsViewBody> createState() => _ProductDetailsViewBodyState();
}

class _ProductDetailsViewBodyState extends State<ProductDetailsViewBody> {
  int _quantity = 1;

  bool get _inStock => widget.productModel.stock > 0;
  int get _maxQuantity =>
      widget.productModel.stock > 0 ? widget.productModel.stock : 99;

  @override
  void didUpdateWidget(covariant ProductDetailsViewBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productModel.id != widget.productModel.id) {
      _quantity = 1;
    }
  }

  void _decrease() {
    if (_quantity > 1) setState(() => _quantity--);
  }

  void _increase() {
    if (_quantity < _maxQuantity) setState(() => _quantity++);
  }

  Future<void> _addToCart() async {
    if (!_inStock) return;
    if (!isSignedIn()) {
      await requireSignIn(
        context,
        message: 'Sign in to add pieces to your cart.',
      );
      return;
    }
    context.read<CartCubit>().addToCart(
      widget.productModel,
      quantity: _quantity,
    );
    _showAddedToast();
  }

  void _showAddedToast() {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Added to cart',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamilyBody,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.toastText,
          ),
        ),
        backgroundColor: AppColors.toastBackground,
        behavior: SnackBarBehavior.floating,
        shape: const StadiumBorder(),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        elevation: 0,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.productModel;
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.detailTopGap,
            AppSpacing.pageHorizontal,
            AppSpacing.detailContentBottomGap,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductDetailsTopBar(
                onBack: widget.onBack,
                favoriteProductId: product.id ?? '',
                favoriteProductName: product.name ?? '',
              ),
              const SizedBox(height: AppSpacing.detailHeaderToImageGap),
              ProductDetailsImageHeader(productModel: product),
              const SizedBox(height: AppSpacing.detailImageToInfoGap),
              ProductDetailsInfo(productModel: product),
              RelatedProductsSection(product: product),
            ],
          ),
        ),
      ),
      bottomNavigationBar: ProductDetailsBottomBar(
        quantity: _quantity,
        canDecrease: _quantity > 1,
        canIncrease: _quantity < _maxQuantity,
        inStock: _inStock,
        onDecrease: _decrease,
        onIncrease: _increase,
        onAddToCart: _addToCart,
      ),
    );
  }
}
