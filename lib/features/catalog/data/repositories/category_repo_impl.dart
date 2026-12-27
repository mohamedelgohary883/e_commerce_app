import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/category_repo.dart';
import 'package:e_commerce_app/features/catalog/data/datasources/category_data_source.dart';
import 'package:e_commerce_app/features/catalog/data/models/category_model.dart';
import 'package:fpdart/fpdart.dart';

class CategoryRepoImpl implements CategoryRepo {
  final CategoryDataSource remoteDataSource;
  CategoryRepoImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() {
    return remoteDataSource.getCategories();
  }
}
