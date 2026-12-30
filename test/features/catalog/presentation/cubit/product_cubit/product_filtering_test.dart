import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/fake_product_repo.dart';
import '../../../../../helpers/fixtures.dart';

List<ProductModel> _catalog() {
  return <ProductModel>[
    buildProduct(
      id: 'p1',
      name: 'Leather Tote',
      categories: const <String>['Bags'],
    ),
    buildProduct(
      id: 'p2',
      name: 'Wrist Watch',
      arabicName: 'ساعة يد',
      categories: const <String>[' watches '],
    ),
    buildProduct(
      id: 'p3',
      name: 'Canvas Bag',
      categories: const <String>['bags', 'Travel'],
    ),
    buildProduct(
      id: 'p4',
      name: 'Oud Perfume',
      arabicName: 'عطر عود',
      categories: const <String>['Fragrance'],
    ),
  ];
}

Future<ProductCubit> _loadedCubit() async {
  final ProductCubit cubit = ProductCubit(
    FakeProductRepo(products: _catalog()),
  );
  await cubit.getProducts();
  return cubit;
}

List<String?> _visibleIds(ProductCubit cubit) {
  return (cubit.state as ProductSuccess).visibleProducts
      .map((ProductModel product) => product.id)
      .toList();
}

void main() {
  group('ProductCubit filtering', () {
    test('filters by category case-insensitively and trims the key', () async {
      final ProductCubit cubit = await _loadedCubit();
      addTearDown(cubit.close);

      cubit.selectCategory(' WATCHES ');
      ProductSuccess state = cubit.state as ProductSuccess;
      expect(state.selectedCategory, 'watches');
      expect(_visibleIds(cubit), <String?>['p2']);

      cubit.selectCategory('BAGS');
      state = cubit.state as ProductSuccess;
      expect(state.selectedCategory, 'bags');
      expect(_visibleIds(cubit), <String?>['p1', 'p3']);

      cubit.selectCategory(null);
      state = cubit.state as ProductSuccess;
      expect(state.selectedCategory, isNull);
      expect(_visibleIds(cubit), <String?>['p1', 'p2', 'p3', 'p4']);
    });

    test('search matches product names case-insensitively', () async {
      final ProductCubit cubit = await _loadedCubit();
      addTearDown(cubit.close);

      cubit.applySearchNow('TOTE');
      ProductSuccess state = cubit.state as ProductSuccess;
      expect(state.searchQuery, 'TOTE');
      expect(_visibleIds(cubit), <String?>['p1']);

      cubit.applySearchNow('canvas');
      state = cubit.state as ProductSuccess;
      expect(_visibleIds(cubit), <String?>['p3']);

      cubit.clearSearch();
      state = cubit.state as ProductSuccess;
      expect(state.searchQuery, isEmpty);
      expect(_visibleIds(cubit), <String?>['p1', 'p2', 'p3', 'p4']);
    });

    test('search matches Arabic names', () async {
      final ProductCubit cubit = await _loadedCubit();
      addTearDown(cubit.close);

      cubit.applySearchNow('ساعة');
      expect(_visibleIds(cubit), <String?>['p2']);

      cubit.applySearchNow('عطر');
      expect(_visibleIds(cubit), <String?>['p4']);
    });
  });
}
