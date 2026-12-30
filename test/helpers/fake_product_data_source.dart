import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/datasources/product_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_page.dart';
import 'package:fpdart/fpdart.dart';

class FakeProductDataSource implements ProductDataSource {
  FakeProductDataSource({required this.pages, this.productsById = const {}});

  final Map<int, Either<Failure, ProductPage>> pages;
  final Map<String, ProductModel> productsById;
  final List<int> requestedPages = <int>[];
  final List<int> requestedPageSizes = <int>[];

  @override
  Future<Either<Failure, ProductPage>> getProducts({
    required int page,
    required int pageSize,
  }) async {
    requestedPages.add(page);
    requestedPageSizes.add(pageSize);
    return pages[page] ?? Left(ServerFailure('No page $page'));
  }

  @override
  Future<Either<Failure, ProductModel>> getProductById(String id) async {
    final ProductModel? product = productsById[id];
    if (product == null) return Left(ServerFailure('Missing product $id'));
    return Right(product);
  }
}
