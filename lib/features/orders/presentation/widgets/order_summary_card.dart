import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/presentation/order_formatters.dart';
import 'package:flutter/material.dart';

const double _cardPadding = 16;
const double _thumbSize = 56;
const double _rowGap = 12;

/// Order line items plus Subtotal / Delivery / Total summary card.
class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({super.key, required this.items, required this.total});

  final List<OrderItem> items;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(_cardPadding),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.line, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: _rowGap),
            _OrderLine(item: items[i]),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(vertical: _rowGap),
            child: Divider(height: 1, color: AppColors.line),
          ),
          _SummaryLine(label: 'Subtotal', value: formatMoney(total)),
          const SizedBox(height: 10),
          const _SummaryLine(label: 'Delivery', value: 'Free'),
          const SizedBox(height: 10),
          _SummaryLine(
            label: 'Total',
            value: formatMoney(total),
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _OrderLine extends StatelessWidget {
  const _OrderLine({required this.item});

  final OrderItem item;

  @override
  Widget build(BuildContext context) {
    final Widget placeholder = ColoredBox(color: AppColors.imagePlaceholder);
    final String imageUrl = item.imageUrl.trim();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.cartThumbnail),
          child: SizedBox.square(
            dimension: _thumbSize,
            child: imageUrl.isEmpty
                ? placeholder
                : CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => placeholder,
                    errorWidget: (context, url, error) => placeholder,
                  ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.label,
              ),
              const SizedBox(height: 4),
              Text('Qty ${item.quantity}', style: AppTextStyles.muted),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(formatMoney(item.lineTotal), style: AppTextStyles.price),
      ],
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final TextStyle labelStyle = isTotal
        ? AppTextStyles.label
        : AppTextStyles.muted;
    final TextStyle valueStyle = isTotal
        ? AppTextStyles.price
        : AppTextStyles.label;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(value, style: valueStyle),
      ],
    );
  }
}
