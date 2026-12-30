import 'package:e_commerce_app/core/theme/app_theme.dart';
import 'package:e_commerce_app/features/catalog/presentation/widgets/product_details_image_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fixtures.dart';

void main() {
  Future<void> pumpHeader(
    WidgetTester tester, {
    required List<String> pictures,
    double discountPercentage = 0,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 360,
              child: ProductDetailsImageHeader(
                productModel: buildProduct(
                  id: 'p-gallery',
                  productPictures: pictures,
                  coverPictureUrl: pictures.isEmpty
                      ? 'https://example.com/cover.jpg'
                      : pictures.first,
                  discountPercentage: discountPercentage,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('swipes through multiple images and updates dot semantics', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    try {
      await pumpHeader(
        tester,
        pictures: const <String>[
          'https://example.com/one.jpg',
          'https://example.com/two.jpg',
          'https://example.com/three.jpg',
        ],
        discountPercentage: 15,
      );

      expect(find.byType(PageView), findsOneWidget);
      expect(find.bySemanticsLabel('Image 1 of 3'), findsOneWidget);
      expect(find.text('-15%'), findsOneWidget);

      await tester.drag(find.byType(PageView), const Offset(-320, 0));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Image 2 of 3'), findsOneWidget);

      await tester.drag(find.byType(PageView), const Offset(-320, 0));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Image 3 of 3'), findsOneWidget);
    } finally {
      semantics.dispose();
    }
  });

  testWidgets('single image has no page view or dots', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    try {
      await pumpHeader(
        tester,
        pictures: const <String>['https://example.com/only.jpg'],
      );

      expect(find.byType(PageView), findsNothing);
      expect(find.bySemanticsLabel(RegExp('Image')), findsNothing);
    } finally {
      semantics.dispose();
    }
  });

  testWidgets('empty picture list falls back safely to placeholder', (
    WidgetTester tester,
  ) async {
    await pumpHeader(tester, pictures: const <String>[]);

    expect(find.byType(PageView), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
