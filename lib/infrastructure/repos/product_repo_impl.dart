import 'package:e_commerce_app/core/network/failure.dart';
import 'package:e_commerce_app/domain/repo/product_repo.dart';
import 'package:e_commerce_app/infrastructure/datasources/product_data_source.dart';
import 'package:e_commerce_app/infrastructure/models/product_model.dart';
import 'package:fpdart/fpdart.dart';

class ProductRepoImpl extends ProductRepo {
  final ProductDataSource remoteDataSource;
  ProductRepoImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<ProductModel>>> getProducts() {
    return remoteDataSource.getProducts();
  }

  @override
  Future<Either<Failure, ProductModel>> getProductById(String id) {
    return remoteDataSource.getProductById(id);
  }
}
