import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/widgets/custom_button.dart';
import 'package:e_commerce_app/core/widgets/shopora_empty_state.dart';
import 'package:e_commerce_app/core/widgets/shopora_page_header.dart';
import 'package:e_commerce_app/core/widgets/shopora_toast.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/order_formatters.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/checkout_delivery_form.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/checkout_payment_card.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_section_label.dart';
import 'package:e_commerce_app/features/orders/presentation/widgets/order_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameController;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  bool _placing = false;

  @override
  void initState() {
    super.initState();
    final AuthRepo? authRepo = getIt.isRegistered<AuthRepo>()
        ? getIt<AuthRepo>()
        : null;
    final String? displayName = authRepo?.currentUser?.displayName;
    _fullNameController = TextEditingController(
      text: displayName?.trim() ?? '',
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  List<OrderItem> _orderItems(CartState cartState) {
    final List<CartItem> cartItems = cartState is CartUpdated
        ? cartState.items
        : const <CartItem>[];
    return <OrderItem>[
      for (final CartItem item in cartItems)
        OrderItem(
          productId: item.product.id ?? '',
          name: item.product.name ?? '',
          price: item.product.price ?? 0,
          quantity: item.quantity,
          imageUrl: item.product.coverPictureUrl ?? '',
        ),
    ];
  }

  Future<void> _placeOrder(List<OrderItem> items) async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final OrdersCubit ordersCubit = context.read<OrdersCubit>();
    final CartCubit cartCubit = context.read<CartCubit>();
    setState(() => _placing = true);
    final OrderModel? order = await ordersCubit.placeOrder(
      items: items,
      delivery: OrderDelivery(
        fullName: _fullNameController.text.trim(),
        phone: _phoneController.text.trim(),
        city: _cityController.text.trim(),
        address: _addressController.text.trim(),
      ),
    );
    if (!mounted) return;
    if (order == null) {
      setState(() => _placing = false);
      showShoporaToast(
        context,
        'Could not place your order. Please try again.',
      );
      return;
    }
    cartCubit.clearCart();
    await context.read<NotificationsCubit>().addNotification(
      title: 'Order ${order.id} placed',
      body: 'Total ${formatMoney(order.total)} · Cash on delivery',
    );
    if (!mounted) return;
    context.pushReplacement('/order_success/${order.id}');
  }

  @override
  Widget build(BuildContext context) {
    final CartState cartState = context.watch<CartCubit>().state;
    final List<OrderItem> items = _orderItems(cartState);
    final double total = cartState is CartUpdated ? cartState.totalPrice : 0;
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.detailTopGap,
                AppSpacing.pageHorizontal,
                0,
              ),
              child: ShoporaPageHeader(
                title: 'Checkout',
                onBack: () =>
                    context.canPop() ? context.pop() : context.go('/cart_view'),
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? ShoporaEmptyState(
                      icon: Icons.shopping_bag_outlined,
                      title: 'Your cart is empty',
                      message: 'Add pieces to your cart before checking out.',
                      actionLabel: 'Browse products',
                      onAction: () => context.go('/home_view'),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageHorizontal,
                        16,
                        AppSpacing.pageHorizontal,
                        AppSpacing.pageBottomGap,
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            OrderSummaryCard(items: items, total: total),
                            const OrderSectionLabel('Delivery details'),
                            CheckoutDeliveryForm(
                              fullNameController: _fullNameController,
                              phoneController: _phoneController,
                              cityController: _cityController,
                              addressController: _addressController,
                            ),
                            const OrderSectionLabel('Payment'),
                            const CheckoutPaymentCard(),
                            const SizedBox(height: 20),
                            CustomButton(
                              isLoading: _placing,
                              onPressed: _placing
                                  ? null
                                  : () => _placeOrder(items),
                              text: 'Place order',
                              trailingIcon: Icons.arrow_forward,
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
