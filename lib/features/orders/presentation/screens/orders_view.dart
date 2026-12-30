import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:e_commerce_app/core/widgets/shopora_page_header.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Local saved orders list, newest first.
class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.detailTopGap,
                AppSpacing.pageHorizontal,
                0,
              ),
              child: ShoporaPageHeader(
                title: 'Orders',
                onBack: () =>
                    context.canPop() ? context.pop() : context.go('/home_view'),
              ),
            ),
            Expanded(
              child: BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  if (state.isEmpty) {
                    return ShoporaEmptyState(
                      icon: Icons.receipt_long_outlined,
                      title: 'No orders yet',
                      message: 'Orders you place will appear here.',
                      actionLabel: 'Browse products',
                      onAction: () => context.go('/home_view'),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      16,
                      AppSpacing.pageHorizontal,
                      AppSpacing.pageBottomGap,
                    ),
                    itemCount: state.orders.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final order = state.orders[index];
                      return OrderCard(
                        order: order,
                        onTap: () => context.push('/orders/${order.id}'),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
