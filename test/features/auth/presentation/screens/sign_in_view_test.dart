import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/screens/sign_in_view.dart';
import 'package:e_commerce_app/features/auth/presentation/session/auth_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/fake_auth_repo.dart';

void main() {
  late FakeAuthRepo repo;

  setUp(() async {
    await getIt.reset();
    repo = FakeAuthRepo(signedIn: false);
    getIt.registerSingleton<AuthRepo>(repo);
    getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepo>()));
    AuthSession.instance.signedIn.value = false;
  });

  tearDown(() async {
    AuthSession.instance.signedIn.value = false;
    await getIt.reset();
  });

  testWidgets('sign-in screen renders brand, fields, and auth actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const SignInView()),
    );

    expect(find.text('Shopora'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.widgetWithText(ElevatedButton, 'Sign in'), findsOneWidget);
    expect(
      find.widgetWithText(OutlinedButton, 'Continue with Google'),
      findsOneWidget,
    );
    expect(find.text('Continue as guest'), findsOneWidget);
  });

  testWidgets('successful sign-in returns to origin and guest goes home', (
    WidgetTester tester,
  ) async {
    final GoRouter router = GoRouter(
      initialLocation: '/product_details_view/p1',
      routes: [
        GoRoute(
          path: '/product_details_view/:id',
          builder: (context, state) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.push('/sign_in_view'),
                child: const Text('Open sign in'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/sign_in_view',
          builder: (context, state) => const SignInView(),
        ),
        GoRoute(
          path: '/home_view',
          builder: (context, state) => const Scaffold(body: Text('Guest home')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    );
    await tester.tap(find.text('Open sign in'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'alex@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    final Finder signIn = find.widgetWithText(ElevatedButton, 'Sign in');
    await tester.ensureVisible(signIn);
    await tester.tap(signIn);
    await tester.pumpAndSettle();

    expect(find.text('Open sign in'), findsOneWidget);
    expect(repo.signedIn, isTrue);
    expect(AuthSession.instance.isSignedIn, isTrue);

    await tester.tap(find.text('Open sign in'));
    await tester.pumpAndSettle();
    final Finder guest = find.text('Continue as guest');
    await tester.ensureVisible(guest);
    await tester.tap(guest);
    await tester.pumpAndSettle();
    expect(find.text('Guest home'), findsOneWidget);
  });
}
