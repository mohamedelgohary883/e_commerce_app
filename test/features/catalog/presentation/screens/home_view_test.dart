import 'package:e_commerce_app/app/di/injection.dart';
import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:e_commerce_app/features/catalog/presentation/screens/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_auth_repo.dart';
import '../../../../helpers/fake_product_repo.dart';

void main() {
  late FakeProductRepo repo;

  setUp(() async {
    await getIt.reset();
    getIt.registerSingleton<AuthRepo>(FakeAuthRepo());
  });

  tearDown(() async {
    await getIt.reset();
  });

  Future<void> pumpHome(WidgetTester tester) async {
    getIt.registerFactory<ProductCubit>(() => ProductCubit(repo));
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const HomeView()),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('home renders the empty catalog state', (
    WidgetTester tester,
  ) async {
    repo = FakeProductRepo(products: const []);
    await pumpHome(tester);

    expect(repo.getProductsCalls, 1);
    expect(find.text('No pieces yet'), findsOneWidget);
    expect(
      find.text('New arrivals are on their way. Check back soon.'),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('home renders error state and Try again reloads', (
    WidgetTester tester,
  ) async {
    repo = FakeProductRepo(failure: ServerFailure('Network offline'));
    await pumpHome(tester);

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.text('Network offline'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Try again'), findsOneWidget);
    expect(find.text('No pieces yet'), findsNothing);

    repo.failure = null;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(repo.getProductsCalls, 2);
    expect(find.text('No pieces yet'), findsOneWidget);
  });
}
