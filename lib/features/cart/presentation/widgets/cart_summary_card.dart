import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

/// Flat white summary card with subtotal, free delivery, total, checkout.
class CartSummaryCard extends StatelessWidget {
  const CartSummaryCard({
    super.key,
    required this.subtotal,
    required this.onCheckout,
  });

  final double subtotal;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final String total = _money(subtotal);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.cartSummaryPadding),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(
              color: AppColors.line,
              width: AppSizes.borderWidth,
            ),
          ),
          child: Column(
            children: [
              _SummaryRow(label: 'Subtotal', value: total),
              const SizedBox(height: AppSpacing.cartSummaryRowGap),
              const _SummaryRow(label: 'Delivery', value: 'Free'),
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppSpacing.cartDividerVerticalGap,
                ),
                child: Divider(
                  height: 1,
                  thickness: AppSizes.borderWidth,
                  color: AppColors.line,
                ),
              ),
              _SummaryRow(label: 'Total', value: total, isTotal: true),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.cartCheckoutTopGap),
        CustomButton(
          onPressed: onCheckout,
          text: 'Checkout',
          trailingIcon: Icons.arrow_forward,
        ),
      ],
    );
  }
}

String _money(double amount) => '\$${amount.toStringAsFixed(2)}';

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    const String family = AppTextStyles.fontFamilyBody;
    final TextStyle labelStyle = isTotal
        ? const TextStyle(
            fontFamily: family,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          )
        : const TextStyle(
            fontFamily: family,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.muted,
          );
    final TextStyle valueStyle = isTotal
        ? const TextStyle(
            fontFamily: family,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.pine,
          )
        : const TextStyle(
            fontFamily: family,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.ink,
          );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(value, style: valueStyle),
      ],
    );
  }
}
