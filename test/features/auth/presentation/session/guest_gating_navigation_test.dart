import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_item.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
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
    getIt.registerSingleton<AuthRepo>(FakeAuthRepo(signedIn: false));
    AuthSession.instance.refresh();
  });

  tearDown(() async {
    AuthSession.instance.signedIn.value = false;
    await getIt.reset();
  });

  testWidgets('prompt Sign In opens sign-in screen without replaying action', (
    WidgetTester tester,
  ) async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    final CartCubit cartCubit = CartCubit(storage);
    final FavoritesCubit favoritesCubit = FavoritesCubit(storage);
    addTearDown(cartCubit.close);
    addTearDown(favoritesCubit.close);

    final GoRouter router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => MultiBlocProvider(
            providers: [
              BlocProvider<CartCubit>.value(value: cartCubit),
              BlocProvider<FavoritesCubit>.value(value: favoritesCubit),
            ],
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 200,
                  height: 300,
                  child: ProductItem(
                    productModel: buildProduct(
                      id: 'p1',
                      name: 'Leather Tote',
                      price: 50,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/sign_in_view',
          builder: (context, state) => Scaffold(
            body: Text('Sign in from ${state.uri.queryParameters['from']}'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Sign in from /home'), findsOneWidget);
    final CartState state = cartCubit.state;
    expect(state is CartUpdated ? state.totalCount : 0, 0);
  });
}
