import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_catalog_result.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_page.dart';
import 'package:e_commerce_app/features/catalog/data/repositories/product_repo_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../helpers/fake_product_data_source.dart';
import '../../../../helpers/fixtures.dart';

List<ProductModel> _products(int count) {
  return List<ProductModel>.generate(
    count,
    (int index) =>
        buildProduct(id: 'p${index + 1}', name: 'Product ${index + 1}'),
  );
}

void main() {
  group('ProductRepoImpl.getProducts', () {
    test(
      'merges items across two pages and reports the catalog total',
      () async {
        final List<ProductModel> products = _products(53);
        final Map<int, Either<Failure, ProductPage>> pages =
            <int, Either<Failure, ProductPage>>{
              1: Right<Failure, ProductPage>(
                ProductPage(
                  items: products.sublist(0, 50),
                  page: 1,
                  pageSize: 50,
                  totalCount: 53,
                  hasNextPage: true,
                ),
              ),
              2: Right<Failure, ProductPage>(
                ProductPage(
                  items: products.sublist(50),
                  page: 2,
                  pageSize: 50,
                  totalCount: 53,
                  hasNextPage: false,
                ),
              ),
            };
        final FakeProductDataSource source = FakeProductDataSource(
          pages: pages,
        );
        final ProductRepoImpl repo = ProductRepoImpl(source);

        final result = await repo.getProducts();
        final ProductCatalogResult? catalog = result.fold(
          (_) => null,
          (ProductCatalogResult value) => value,
        );

        expect(catalog, isNotNull);
        expect(catalog!.products, hasLength(53));
        expect(
          catalog.products.map((ProductModel product) => product.id),
          <String>[for (int i = 1; i <= 53; i++) 'p$i'],
        );
        expect(catalog.totalCount, 53);
        expect(catalog.partialMessage, isNull);
        expect(catalog.isPartial, isFalse);
        expect(source.requestedPages, <int>[1, 2]);
        expect(source.requestedPageSizes, <int>[50, 50]);
      },
    );

    test('keeps loaded items with a notice when a later page fails', () async {
      final List<ProductModel> products = _products(60);
      final Map<int, Either<Failure, ProductPage>> pages =
          <int, Either<Failure, ProductPage>>{
            1: Right<Failure, ProductPage>(
              ProductPage(
                items: products.sublist(0, 50),
                page: 1,
                pageSize: 50,
                totalCount: 60,
                hasNextPage: true,
              ),
            ),
            2: Left<Failure, ProductPage>(ServerFailure('Page 2 unavailable')),
          };
      final FakeProductDataSource source = FakeProductDataSource(pages: pages);
      final ProductRepoImpl repo = ProductRepoImpl(source);

      final result = await repo.getProducts();
      final ProductCatalogResult? catalog = result.fold(
        (_) => null,
        (ProductCatalogResult value) => value,
      );

      expect(catalog, isNotNull);
      expect(catalog!.products, hasLength(50));
      expect(catalog.products.first.id, 'p1');
      expect(catalog.products.last.id, 'p50');
      expect(catalog.totalCount, 60);
      expect(catalog.isPartial, isTrue);
      expect(
        catalog.partialMessage,
        "Some products couldn't be loaded. Showing 50 of 60 pieces.",
      );
      expect(source.requestedPages, <int>[1, 2]);
    });

    test('returns the failure when the first page fails', () async {
      final Map<int, Either<Failure, ProductPage>> pages =
          <int, Either<Failure, ProductPage>>{
            1: Left<Failure, ProductPage>(
              ServerFailure('First page unavailable'),
            ),
          };
      final FakeProductDataSource source = FakeProductDataSource(pages: pages);
      final ProductRepoImpl repo = ProductRepoImpl(source);

      final result = await repo.getProducts();
      final Failure? failure = result.fold(
        (Failure value) => value,
        (_) => null,
      );

      expect(failure, isA<ServerFailure>());
      expect(failure!.errMessage, 'First page unavailable');
      expect(source.requestedPages, <int>[1]);
    });
  });
}
