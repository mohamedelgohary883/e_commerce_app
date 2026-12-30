import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/shopora_page_header.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/domain/order_status.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_delivery_card.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_meta_card.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_section_label.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_status_timeline.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Saved order details: items, totals, and delivery info.
class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({super.key, required this.orderId});

  final String orderId;

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/orders');
    }
  }

  @override
  Widget build(BuildContext context) {
    final OrderModel? order = context.watch<OrdersCubit>().state.orderById(
      orderId,
    );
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
                title: 'Order details',
                onBack: () => _goBack(context),
              ),
            ),
            Expanded(
              child: order == null
                  ? _MissingOrder(onBack: () => _goBack(context))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageHorizontal,
                        16,
                        AppSpacing.pageHorizontal,
                        AppSpacing.pageBottomGap,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          OrderMetaCard(order: order),
                          const OrderSectionLabel('Order status'),
                          OrderStatusTimeline(
                            status: deriveOrderStatus(order.createdAt),
                          ),
                          const OrderSectionLabel('Items'),
                          OrderSummaryCard(
                            items: order.items,
                            total: order.total,
                          ),
                          const OrderSectionLabel('Delivery details'),
                          OrderDeliveryCard(delivery: order.delivery),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MissingOrder extends StatelessWidget {
  const _MissingOrder({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Order not found', style: AppTextStyles.sectionHeading),
            const SizedBox(height: 16),
            CustomButton(onPressed: onBack, text: 'Back'),
          ],
        ),
      ),
    );
  }
}
