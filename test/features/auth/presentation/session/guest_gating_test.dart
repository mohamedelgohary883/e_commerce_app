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

import '../../../../helpers/fake_auth_repo.dart';
import '../../../../helpers/fake_local_storage.dart';
import '../../../../helpers/fixtures.dart';

int _cartCount(CartCubit cubit) {
  final CartState state = cubit.state;
  return state is CartUpdated ? state.totalCount : 0;
}

void main() {
  late FakeAuthRepo authRepo;

  setUp(() async {
    await getIt.reset();
    authRepo = FakeAuthRepo(signedIn: false);
    getIt.registerSingleton<AuthRepo>(authRepo);
    AuthSession.instance.refresh();
  });

  tearDown(() async {
    AuthSession.instance.signedIn.value = false;
    await getIt.reset();
  });

  test('AuthSession reflects the AuthRepo and notifies on refresh', () {
    expect(AuthSession.instance.isSignedIn, isFalse);

    final List<bool> changes = <bool>[];
    void listener() => changes.add(AuthSession.instance.signedIn.value);
    AuthSession.instance.signedIn.addListener(listener);
    addTearDown(() => AuthSession.instance.signedIn.removeListener(listener));

    authRepo.signedIn = true;
    expect(AuthSession.instance.isSignedIn, isTrue);
    AuthSession.instance.refresh();
    expect(changes, <bool>[true]);

    authRepo.signedIn = false;
    AuthSession.instance.refresh();
    expect(changes, <bool>[true, false]);
  });

  group('product gating', () {
    late FakeLocalStorageService storage;
    late CartCubit cartCubit;
    late FavoritesCubit favoritesCubit;

    setUp(() {
      storage = FakeLocalStorageService();
      cartCubit = CartCubit(storage);
      favoritesCubit = FavoritesCubit(storage);
    });

    tearDown(() async {
      await cartCubit.close();
      await favoritesCubit.close();
    });

    Widget buildItem() {
      return MaterialApp(
        theme: AppTheme.light,
        home: MultiBlocProvider(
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
                    price: 129.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    testWidgets('guest add-to-cart and favorite actions prompt sign in', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(buildItem());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(find.text('Sign in to continue'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(storage.cartWrites, 0);
      expect(_cartCount(cartCubit), 0);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Sign in to continue'), findsNothing);

      await tester.tap(find.byIcon(Icons.favorite_border));
      await tester.pumpAndSettle();
      expect(find.text('Sign in to continue'), findsOneWidget);
      expect(favoritesCubit.isFavorite('p1'), isFalse);
      expect(storage.favoriteWrites, 0);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Sign in to continue'), findsNothing);
    });

    testWidgets('signed-in add-to-cart and favorite toggle work directly', (
      WidgetTester tester,
    ) async {
      authRepo.signedIn = true;
      await tester.pumpWidget(buildItem());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(find.text('Sign in to continue'), findsNothing);
      expect(_cartCount(cartCubit), 1);
      expect(storage.cartWrites, 1);

      await tester.tap(find.byIcon(Icons.favorite_border));
      await tester.pumpAndSettle();
      expect(favoritesCubit.isFavorite('p1'), isTrue);
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(storage.favoriteWrites, 1);
    });
  });
}
