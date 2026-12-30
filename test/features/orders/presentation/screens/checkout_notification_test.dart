import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/screens/checkout_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/fake_auth_repo.dart';
import '../../../../helpers/fake_local_storage.dart';
import '../../../../helpers/fixtures.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    getIt.registerSingleton<AuthRepo>(FakeAuthRepo(displayName: 'Alex Morgan'));
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('placing an order adds a local notification with its total', (
    WidgetTester tester,
  ) async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    final CartCubit cartCubit = CartCubit(storage)
      ..addToCart(
        buildProduct(
          id: 'p1',
          name: 'Leather Tote',
          price: 129.5,
          coverPictureUrl: 'https://example.com/tote.jpg',
        ),
        quantity: 2,
      );
    final OrdersCubit ordersCubit = OrdersCubit(storage);
    final NotificationsCubit notificationsCubit = NotificationsCubit(storage);
    addTearDown(cartCubit.close);
    addTearDown(ordersCubit.close);
    addTearDown(notificationsCubit.close);

    final GoRouter router = GoRouter(
      initialLocation: '/checkout',
      routes: [
        GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutView(),
        ),
        GoRoute(
          path: '/order_success/:id',
          builder: (context, state) =>
              const Scaffold(body: Center(child: Text('Order success screen'))),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<CartCubit>.value(value: cartCubit),
          BlocProvider<OrdersCubit>.value(value: ordersCubit),
          BlocProvider<NotificationsCubit>.value(value: notificationsCubit),
        ],
        child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(1), '01012345678');
    await tester.enterText(find.byType(TextFormField).at(2), 'Cairo');
    await tester.enterText(find.byType(TextFormField).at(3), '12 Nile Street');
    final Finder placeOrder = find.widgetWithText(
      ElevatedButton,
      'Place order',
    );
    await tester.ensureVisible(placeOrder);
    await tester.tap(placeOrder);
    await tester.pumpAndSettle();

    expect(find.text('Order success screen'), findsOneWidget);
    final cartState = cartCubit.state;
    expect(cartState is CartUpdated && cartState.items.isEmpty, isTrue);
    expect(ordersCubit.state.orders, hasLength(1));
    final String orderId = ordersCubit.state.orders.first.id;
    expect(notificationsCubit.state.notifications, hasLength(1));
    expect(notificationsCubit.state.unreadCount, 1);
    expect(
      notificationsCubit.state.notifications.first.title,
      'Order $orderId placed',
    );
    expect(
      notificationsCubit.state.notifications.first.body,
      'Total \$259.00 · Cash on delivery',
    );
    expect(storage.notificationWrites, 1);
    expect(storage.notificationsSnapshot, isNotNull);
  });
}
