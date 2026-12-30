import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:e_commerce_app/features/orders/presentation/screens/checkout_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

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

  testWidgets('checkout prefills name and shows inline validation errors', (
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
    addTearDown(cartCubit.close);
    addTearDown(ordersCubit.close);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: MultiBlocProvider(
          providers: [
            BlocProvider<CartCubit>.value(value: cartCubit),
            BlocProvider<OrdersCubit>.value(value: ordersCubit),
          ],
          child: const CheckoutView(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('Leather Tote'), findsOneWidget);
    expect(find.text('Qty 2'), findsOneWidget);
    expect(find.text('Cash on delivery'), findsOneWidget);
    expect(find.text('Subtotal'), findsOneWidget);
    expect(find.text('Free'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('\$259.00'), findsNWidgets(3));

    final List<InputDecorator> decorators = tester
        .widgetList<InputDecorator>(find.byType(InputDecorator))
        .toList();
    expect(decorators.map((d) => d.decoration.hintText), <String>[
      'Enter your full name',
      'Enter your phone number',
      'Enter your city',
      'Enter your address',
    ]);
    expect(
      decorators.first.decoration.hintStyle?.color,
      AppColors.muted.withValues(alpha: 0.6),
    );

    final Finder placeOrder = find.widgetWithText(
      ElevatedButton,
      'Place order',
    );
    await tester.ensureVisible(placeOrder);
    await tester.tap(placeOrder);
    await tester.pumpAndSettle();

    expect(find.text('Phone number is required'), findsOneWidget);
    expect(find.text('City is required'), findsOneWidget);
    expect(find.text('Address is required'), findsOneWidget);
    expect(find.text('Full name is required'), findsNothing);
    expect(ordersCubit.state.isEmpty, isTrue);
    expect(storage.orderWrites, 0);

    final Finder phoneField = find.byType(TextFormField).at(1);
    await tester.ensureVisible(phoneField);
    await tester.enterText(phoneField, '12ab');
    await tester.pumpAndSettle();
    await tester.ensureVisible(placeOrder);
    await tester.pumpAndSettle();
    await tester.tap(placeOrder);
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid phone number'), findsOneWidget);
    expect(ordersCubit.state.isEmpty, isTrue);
  });
}
