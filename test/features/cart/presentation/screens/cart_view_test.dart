import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/presentation/screens/cart_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_auth_repo.dart';
import '../../../../helpers/fake_local_storage.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    getIt.registerSingleton<AuthRepo>(FakeAuthRepo(signedIn: true));
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('cart empty state renders Browse products when signed in', (
    WidgetTester tester,
  ) async {
    final FakeLocalStorageService storage = FakeLocalStorageService();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: BlocProvider<CartCubit>(
            create: (_) => CartCubit(storage),
            child: const CartView(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Your cart'), findsOneWidget);
    expect(find.text('Your cart is empty'), findsOneWidget);
    expect(
      find.text('Pieces you add to your cart will appear here.'),
      findsOneWidget,
    );
    expect(
      find.widgetWithText(ElevatedButton, 'Browse products'),
      findsOneWidget,
    );
  });
}
