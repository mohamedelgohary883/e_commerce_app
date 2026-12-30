import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/presentation/screens/cart_view.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:e_commerce_app/features/favorites/presentation/widgets/favorites_view_body.dart';
import 'package:e_commerce_app/features/notifications/presentation/cubit/notifications_cubit/notifications_cubit.dart';
import 'package:e_commerce_app/features/profile/presentation/screens/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_auth_repo.dart';
import '../../../../helpers/fake_local_storage.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    AuthSession.instance.signedIn.value = false;
    getIt.registerSingleton<AuthRepo>(FakeAuthRepo(signedIn: false));
    getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepo>()));
  });

  tearDown(() async {
    AuthSession.instance.signedIn.value = false;
    await getIt.reset();
  });

  testWidgets('guest cart shows honest sign-in empty state', (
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
    expect(find.text('Sign in to use your cart'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);
    expect(find.text('Your cart is empty'), findsNothing);
  });

  testWidgets('guest favorites shows honest sign-in empty state', (
    WidgetTester tester,
  ) async {
    final FakeLocalStorageService storage = FakeLocalStorageService();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider<FavoritesCubit>(
          create: (_) => FavoritesCubit(storage),
          child: const Scaffold(body: FavoritesViewBody()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Sign in to see favorites'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);
  });

  testWidgets('guest profile shows Guest shopper, Sign In, and no Log out', (
    WidgetTester tester,
  ) async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider<NotificationsCubit>(
          create: (_) => NotificationsCubit(storage),
          child: const ProfileView(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Guest shopper'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Log out'), findsNothing);
  });
}
