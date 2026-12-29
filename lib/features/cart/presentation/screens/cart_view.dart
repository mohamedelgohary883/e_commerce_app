import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:e_commerce_app/core/widgets/shopora_toast.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/presentation/widgets/cart_item_card.dart';
import 'package:e_commerce_app/features/cart/presentation/widgets/cart_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.ivory,
      child: SafeArea(
        bottom: false,
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final List<CartItem> items = state is CartUpdated
                ? state.items
                : const <CartItem>[];
            final int totalCount = state is CartUpdated ? state.totalCount : 0;
            final double subtotal = state is CartUpdated ? state.totalPrice : 0;
            final String countLabel = totalCount == 1
                ? '1 item'
                : '$totalCount items';

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    AppSpacing.pageTopGap,
                    AppSpacing.pageHorizontal,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your cart', style: AppTextStyles.screenHeading),
                      if (items.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.countLabelTopGap),
                        Text(countLabel, style: AppTextStyles.muted),
                      ],
                    ],
                  ),
                ),
                Expanded(
                  child: items.isEmpty
                      ? ShoporaEmptyState(
                          icon: Icons.shopping_bag_outlined,
                          title: 'Your cart is empty',
                          message:
                              'Pieces you add to your cart will appear here.',
                          actionLabel: 'Browse products',
                          onAction: () => context.go('/home_view'),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.pageHorizontal,
                            AppSpacing.pageHeadingGap,
                            AppSpacing.pageHorizontal,
                            AppSpacing.pageBottomGap,
                          ),
                          children: [
                            for (int i = 0; i < items.length; i++) ...[
                              if (i > 0)
                                const SizedBox(height: AppSpacing.cartItemGap),
                              CartItemCard(item: items[i]),
                            ],
                            const SizedBox(
                              height: AppSpacing.cartSummaryTopGap,
                            ),
                            CartSummaryCard(
                              subtotal: subtotal,
                              onCheckout: () => showShoporaToast(
                                context,
                                'Checkout is not available yet',
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
