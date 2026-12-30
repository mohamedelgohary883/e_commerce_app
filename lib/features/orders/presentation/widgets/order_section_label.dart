import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Section heading used across checkout and order details.
class OrderSectionLabel extends StatelessWidget {
  const OrderSectionLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 12),
      child: Text(label, style: AppTextStyles.sectionHeading),
    );
  }
}
