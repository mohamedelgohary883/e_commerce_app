import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_catalog_result.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class ProductRepo {
  Future<Either<Failure, ProductCatalogResult>> getProducts();
  Future<Either<Failure, ProductModel>> getProductById(String id);
}
