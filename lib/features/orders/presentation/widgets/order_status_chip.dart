import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/orders/domain/order_status.dart';
import 'package:flutter/material.dart';

/// Pill showing the local demo status derived from order age.
class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color foreground) = switch (status) {
      OrderStatus.placed => (AppColors.mint, AppColors.pine),
      OrderStatus.preparing => (
        AppColors.gold.withValues(alpha: 0.18),
        AppColors.gold,
      ),
      OrderStatus.onTheWay => (
        AppColors.emerald.withValues(alpha: 0.14),
        AppColors.emeraldText,
      ),
      OrderStatus.delivered => (AppColors.pineSurface, AppColors.onPine),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Text(
        status.label,
        style: AppTextStyles.badge.copyWith(color: foreground),
      ),
    );
  }
}
