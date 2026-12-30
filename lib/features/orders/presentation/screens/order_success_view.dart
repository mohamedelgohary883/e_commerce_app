import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Confirmation shown after a local order is placed.
class OrderSuccessView extends StatelessWidget {
  const OrderSuccessView({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final OrderModel? order = context.watch<OrdersCubit>().state.orderById(
      orderId,
    );
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      size: 46,
                      color: AppColors.pine,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Order placed',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.screenHeading,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Thank you — your order has been saved on this device.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.muted,
                  ),
                  if (order != null) ...[
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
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
                          Text(
                            'ORDER CODE',
                            style: AppTextStyles.eyebrow.copyWith(fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            order.id,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.sectionHeading.copyWith(
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 28),
                  CustomButton(
                    onPressed: () => context.pushReplacement('/orders'),
                    text: 'View orders',
                    trailingIcon: Icons.arrow_forward,
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => context.go('/home_view'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.pine,
                      minimumSize: const Size(0, 48),
                      textStyle: AppTextStyles.label.copyWith(
                        color: AppColors.pine,
                      ),
                    ),
                    child: const Text('Continue shopping'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
