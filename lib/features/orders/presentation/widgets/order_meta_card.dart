import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/domain/order_status.dart';
import 'package:e_commerce_app/features/orders/presentation/order_formatters.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_status_chip.dart';
import 'package:flutter/material.dart';

/// Order code, timestamp, item count and status card for order details.
class OrderMetaCard extends StatelessWidget {
  const OrderMetaCard({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final String countLabel = order.itemCount == 1
        ? '1 item'
        : '${order.itemCount} items';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.line, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(order.id, style: AppTextStyles.label)),
              const SizedBox(width: 8),
              OrderStatusChip(status: deriveOrderStatus(order.createdAt)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            formatOrderDate(order.createdAt),
            style: AppTextStyles.muted.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(countLabel, style: AppTextStyles.muted.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}
