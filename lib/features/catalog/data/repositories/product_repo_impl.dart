import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/datasources/product_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_catalog_result.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_page.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:fpdart/fpdart.dart';

class ProductRepoImpl extends ProductRepo {
  ProductRepoImpl(this.remoteDataSource);

  final ProductDataSource remoteDataSource;

  static const int _pageSize = 50;
  static const int _maxPages = 10;

  @override
  Future<Either<Failure, ProductCatalogResult>> getProducts() async {
    final List<ProductModel> loaded = <ProductModel>[];
    int totalCount = 0;
    bool hasMore = false;

    for (int page = 1; page <= _maxPages; page++) {
      final pageResult = await remoteDataSource.getProducts(
        page: page,
        pageSize: _pageSize,
      );
      final ({Failure? failure, ProductPage? page}) outcome = pageResult
          .fold<({Failure? failure, ProductPage? page})>(
            (failure) => (failure: failure, page: null),
            (page) => (failure: null, page: page),
          );

      if (outcome.failure != null || outcome.page == null) {
        if (page == 1) {
          return Left(
            outcome.failure ?? ServerFailure('Could not load products.'),
          );
        }
        return Right(
          ProductCatalogResult(
            products: List<ProductModel>.unmodifiable(loaded),
            totalCount: totalCount,
            partialMessage: _partialMessage(loaded.length, totalCount),
          ),
        );
      }

      final ProductPage fetched = outcome.page!;
      if (page == 1) totalCount = fetched.totalCount;
      loaded.addAll(fetched.items);
      hasMore = fetched.hasNextPage && fetched.items.length >= _pageSize;
      if (!hasMore) break;
    }

    final bool capped = hasMore;
    final int reportedTotal = totalCount > loaded.length
        ? totalCount
        : loaded.length;
    return Right(
      ProductCatalogResult(
        products: List<ProductModel>.unmodifiable(loaded),
        totalCount: reportedTotal,
        partialMessage: capped
            ? _partialMessage(loaded.length, reportedTotal, capped: true)
            : null,
      ),
    );
  }

  String _partialMessage(int loaded, int total, {bool capped = false}) {
    if (capped) {
      return total > loaded
          ? 'Showing the first $loaded of $total pieces.'
          : 'Showing the first $loaded pieces.';
    }
    return total > loaded
        ? "Some products couldn't be loaded. Showing $loaded of $total pieces."
        : "Some products couldn't be loaded.";
  }

  @override
  Future<Either<Failure, ProductModel>> getProductById(String id) {
    return remoteDataSource.getProductById(id);
  }
}
