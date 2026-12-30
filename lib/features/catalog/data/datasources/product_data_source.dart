import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_page.dart';
import 'package:fpdart/fpdart.dart';

abstract class ProductDataSource {
  Future<Either<Failure, ProductPage>> getProducts({
    required int page,
    required int pageSize,
  });

  Future<Either<Failure, ProductModel>> getProductById(String id);
}

class ProductDataSourceImpl implements ProductDataSource {
  ProductDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<Either<Failure, ProductPage>> getProducts({
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await apiService.get(
        '/products',
        queryParameters: <String, dynamic>{'page': page, 'pageSize': pageSize},
      );
      final data = response.data as Map<String, dynamic>;
      return Right(ProductPage.fromJson(data));
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductModel>> getProductById(String id) async {
    try {
      final response = await apiService.get('/products/$id');
      final product = ProductModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      return Right(product);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
