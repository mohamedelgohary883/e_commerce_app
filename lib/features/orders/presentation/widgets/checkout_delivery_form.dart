import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/features/orders/presentation/checkout_validation.dart';
import 'package:flutter/material.dart';

/// Delivery form fields for checkout with quiet placeholder hints so entered
/// text is easy to tell apart from the hint.
class CheckoutDeliveryForm extends StatelessWidget {
  const CheckoutDeliveryForm({
    super.key,
    required this.fullNameController,
    required this.phoneController,
    required this.cityController,
    required this.addressController,
  });

  final TextEditingController fullNameController;
  final TextEditingController phoneController;
  final TextEditingController cityController;
  final TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    final TextStyle hintStyle = AppTextStyles.muted.copyWith(
      color: AppColors.muted.withValues(alpha: 0.6),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextFormField(
          controller: fullNameController,
          label: 'Full name',
          text: 'Enter your full name',
          hintStyle: hintStyle,
          validator: CheckoutValidation.fullName,
        ),
        const SizedBox(height: 14),
        CustomTextFormField(
          controller: phoneController,
          label: 'Phone number',
          text: 'Enter your phone number',
          hintStyle: hintStyle,
          keyboardType: TextInputType.phone,
          validator: CheckoutValidation.phone,
        ),
        const SizedBox(height: 14),
        CustomTextFormField(
          controller: cityController,
          label: 'City',
          text: 'Enter your city',
          hintStyle: hintStyle,
          validator: CheckoutValidation.city,
        ),
        const SizedBox(height: 14),
        CustomTextFormField(
          controller: addressController,
          label: 'Address',
          text: 'Enter your address',
          hintStyle: hintStyle,
          validator: CheckoutValidation.address,
        ),
      ],
    );
  }
}
