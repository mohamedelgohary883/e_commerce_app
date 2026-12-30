import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/money.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/domain/order_status.dart';
import 'package:e_commerce_app/features/orders/presentation/order_formatters.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_status_chip.dart';
import 'package:flutter/material.dart';

/// Tappable saved-order card for the Orders list.
class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, required this.onTap});

  final OrderModel order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String countLabel = order.itemCount == 1
        ? '1 item'
        : '${order.itemCount} items';
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        side: BorderSide(color: AppColors.line, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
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
              const SizedBox(height: 6),
              Text(
                formatOrderDate(order.createdAt),
                style: AppTextStyles.muted.copyWith(fontSize: 13),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      countLabel,
                      style: AppTextStyles.muted.copyWith(fontSize: 13.5),
                    ),
                  ),
                  Text(formatMoney(order.total), style: AppTextStyles.price),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: AppColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
