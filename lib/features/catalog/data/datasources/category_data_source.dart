import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/models/category_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class CategoryDataSource {
  Future<Either<Failure, List<CategoryModel>>> getCategories();
}

class CategoryDataSourceImpl implements CategoryDataSource {
  final ApiService apiService;
  CategoryDataSourceImpl(this.apiService);

  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    try {
      final response = await apiService.get('/categories');
      final data = response.data as Map<String, dynamic>;
      final items = data['categories'] as List<dynamic>;
      final categories = items
          .map((json) => CategoryModel.fromJson(json as Map<String, dynamic>))
          .toList();
      return Right(categories);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
