import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/fake_product_repo.dart';
import '../../../../../helpers/fixtures.dart';

List<ProductModel> _catalog() {
  return <ProductModel>[
    buildProduct(
      id: 'a',
      name: 'Alpha',
      price: 300,
      rating: 4.5,
      discountPercentage: 5,
    ),
    buildProduct(
      id: 'b',
      name: 'Beta',
      price: 100,
      rating: 4.8,
      discountPercentage: 20,
    ),
    buildProduct(
      id: 'c',
      name: 'Gamma',
      price: 200,
      rating: 4.2,
      discountPercentage: 30,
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

List<String?> _apiOrder(ProductCubit cubit) {
  return (cubit.state as ProductSuccess).products
      .map((ProductModel product) => product.id)
      .toList();
}

void main() {
  group('ProductCubit sorting', () {
    test('orders by price, rating, and discount', () async {
      final ProductCubit cubit = await _loadedCubit();
      addTearDown(cubit.close);

      final Map<ProductSort, List<String?>> expected =
          <ProductSort, List<String?>>{
            ProductSort.priceLowToHigh: <String?>['b', 'c', 'a'],
            ProductSort.priceHighToLow: <String?>['a', 'c', 'b'],
            ProductSort.topRated: <String?>['b', 'a', 'c'],
            ProductSort.biggestDiscount: <String?>['c', 'b', 'a'],
          };

      for (final MapEntry<ProductSort, List<String?>> entry
          in expected.entries) {
        cubit.selectSort(entry.key);
        final ProductSuccess state = cubit.state as ProductSuccess;
        expect(state.sort, entry.key);
        expect(_visibleIds(cubit), entry.value, reason: entry.key.label);
        expect(_apiOrder(cubit), <String?>['a', 'b', 'c']);
      }
    });

    test('featured sort keeps API order after another sort', () async {
      final ProductCubit cubit = await _loadedCubit();
      addTearDown(cubit.close);

      expect(_visibleIds(cubit), <String?>['a', 'b', 'c']);

      cubit.selectSort(ProductSort.priceLowToHigh);
      expect(_visibleIds(cubit), <String?>['b', 'c', 'a']);

      cubit.selectSort(ProductSort.featured);
      final ProductSuccess state = cubit.state as ProductSuccess;
      expect(state.sort, ProductSort.featured);
      expect(_visibleIds(cubit), <String?>['a', 'b', 'c']);
    });
  });
}
