import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_catalog_result.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:fpdart/fpdart.dart';

class FakeProductRepo implements ProductRepo {
  FakeProductRepo({
    List<ProductModel>? products,
    this.partialMessage,
    this.failure,
  }) : products = products ?? <ProductModel>[];

  List<ProductModel> products;
  String? partialMessage;
  Failure? failure;
  int getProductsCalls = 0;

  @override
  Future<Either<Failure, ProductCatalogResult>> getProducts() async {
    getProductsCalls++;
    final Failure? failure = this.failure;
    if (failure != null) return Left(failure);
    return Right(
      ProductCatalogResult(
        products: List<ProductModel>.unmodifiable(products),
        totalCount: products.length,
        partialMessage: partialMessage,
      ),
    );
  }

  @override
  Future<Either<Failure, ProductModel>> getProductById(String id) async {
    for (final ProductModel product in products) {
      if (product.id == id) return Right(product);
    }
    return Left(ServerFailure('Product $id was not found'));
  }
}
