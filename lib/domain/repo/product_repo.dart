import 'package:e_commerce_app/core/network/failure.dart';
import 'package:e_commerce_app/infrastructure/models/product_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class ProductRepo {
  Future<Either<Failure, List<ProductModel>>> getProducts();
  Future<Either<Failure, ProductModel>> getProductById(String id);
}
