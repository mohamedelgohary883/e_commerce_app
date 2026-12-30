import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/related_products.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('selectRelatedProducts', () {
    test(
      'matches shared categories normalized and preserves catalog order',
      () {
        final ProductModel current = buildProduct(
          id: 'p1',
          categories: const <String>[' Bags ', 'Leather'],
        );
        final ProductModel sameId = buildProduct(
          id: 'p1',
          name: 'Duplicate id',
          categories: const <String>['Bags'],
        );
        final ProductModel unrelated = buildProduct(
          id: 'p2',
          categories: const <String>['Shoes'],
        );
        final ProductModel second = buildProduct(
          id: 'p3',
          categories: const <String>['leather'],
        );
        final ProductModel third = buildProduct(
          id: 'p4',
          categories: const <String>['BAGS', 'Sale'],
        );
        final ProductModel noCategories = buildProduct(
          id: 'p5',
          categories: const <String>[''],
        );

        final List<ProductModel> related = selectRelatedProducts(
          current: current,
          catalog: <ProductModel>[
            current,
            sameId,
            unrelated,
            noCategories,
            second,
            third,
          ],
        );

        expect(related, <ProductModel>[second, third]);
      },
    );

    test('returns empty when current has no categories or nothing matches', () {
      final ProductModel current = buildProduct(
        id: 'p1',
        categories: const <String>['Bags'],
      );
      final ProductModel noCategory = buildProduct(id: 'p2');
      final ProductModel other = buildProduct(
        id: 'p3',
        categories: const <String>['Shoes'],
      );

      expect(
        selectRelatedProducts(
          current: noCategory,
          catalog: <ProductModel>[current, other],
        ),
        isEmpty,
      );
      expect(
        selectRelatedProducts(
          current: current,
          catalog: <ProductModel>[current, other, noCategory],
        ),
        isEmpty,
      );
    });

    test('caps results at ten by default and honors a custom limit', () {
      final ProductModel current = buildProduct(
        id: 'current',
        categories: const <String>['Bags'],
      );
      final List<ProductModel> catalog = <ProductModel>[
        current,
        for (int i = 0; i < 12; i++)
          buildProduct(
            id: 'p$i',
            name: 'Product $i',
            categories: const <String>['bags'],
          ),
      ];

      final List<ProductModel> capped = selectRelatedProducts(
        current: current,
        catalog: catalog,
      );
      expect(capped, hasLength(10));
      expect(capped.map((p) => p.id), <String>[
        for (int i = 0; i < 10; i++) 'p$i',
      ]);

      final List<ProductModel> two = selectRelatedProducts(
        current: current,
        catalog: catalog,
        limit: 2,
      );
      expect(two.map((p) => p.id), <String>['p0', 'p1']);
      expect(
        selectRelatedProducts(current: current, catalog: catalog, limit: 0),
        isEmpty,
      );
    });
  });
}
