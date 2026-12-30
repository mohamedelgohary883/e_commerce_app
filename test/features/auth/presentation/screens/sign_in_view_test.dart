import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:e_commerce_app/features/auth/presentation/screens/sign_in_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_auth_repo.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    getIt.registerFactory<AuthCubit>(() => AuthCubit(FakeAuthRepo()));
  });

  tearDown(() async {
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
  });
}
