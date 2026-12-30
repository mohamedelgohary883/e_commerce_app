import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:flutter/material.dart';

/// Saved delivery details plus the cash-on-delivery payment note.
class OrderDeliveryCard extends StatelessWidget {
  const OrderDeliveryCard({super.key, required this.delivery});

  final OrderDelivery delivery;

  @override
  Widget build(BuildContext context) {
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
          _InfoRow(label: 'Name', value: delivery.fullName),
          const SizedBox(height: 10),
          _InfoRow(label: 'Phone', value: delivery.phone),
          const SizedBox(height: 10),
          _InfoRow(label: 'City', value: delivery.city),
          const SizedBox(height: 10),
          _InfoRow(label: 'Address', value: delivery.address),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.muted.copyWith(fontSize: 12.5)),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.body),
      ],
    );
  }
}
