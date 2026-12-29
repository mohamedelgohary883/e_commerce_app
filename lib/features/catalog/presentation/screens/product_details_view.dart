import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_details_cubit/product_details_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_top_bar.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key, required this.productId});

  final String productId;

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home_view');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      builder: (context, state) {
        if (state is ProductDetailsSuccess) {
          return ProductDetailsViewBody(
            productModel: state.product,
            onBack: () => _goBack(context),
          );
        }
        if (state is ProductDetailsFailure) {
          return _DetailsStatusView(
            onBack: () => _goBack(context),
            child: _DetailsErrorState(
              message: state.errorMessage,
              onRetry: () => context
                  .read<ProductDetailsCubit>()
                  .getProductDetails(productId),
            ),
          );
        }
        return _DetailsStatusView(
          onBack: () => _goBack(context),
          child: const SizedBox.square(
            dimension: AppSizes.loadingIndicatorSize,
            child: CircularProgressIndicator(
              strokeWidth: AppSizes.loadingIndicatorStrokeWidth,
              color: AppColors.emerald,
            ),
          ),
        );
      },
    );
  }
}

class _DetailsStatusView extends StatelessWidget {
  const _DetailsStatusView({required this.onBack, required this.child});

  final VoidCallback onBack;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.detailTopGap,
            AppSpacing.pageHorizontal,
            AppSpacing.detailContentBottomGap,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProductDetailsTopBar(onBack: onBack),
              Expanded(child: Center(child: child)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailsErrorState extends StatelessWidget {
  const _DetailsErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Something went wrong',
          textAlign: TextAlign.center,
          style: AppTextStyles.sectionHeading,
        ),
        const SizedBox(height: AppSpacing.homeStateGap),
        Text(message, textAlign: TextAlign.center, style: AppTextStyles.muted),
        const SizedBox(height: AppSpacing.homeStateActionGap),
        CustomButton(onPressed: onRetry, text: 'Try again'),
      ],
    );
  }
}
