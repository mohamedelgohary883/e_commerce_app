import 'package:e_commerce_app/core/network/failure.dart';
import 'package:e_commerce_app/domain/repo/category_repo.dart';
import 'package:e_commerce_app/infrastructure/datasources/category_data_source.dart';
import 'package:e_commerce_app/infrastructure/models/category_model.dart';
import 'package:fpdart/fpdart.dart';

class CategoryRepoImpl implements CategoryRepo {
  final CategoryDataSource remoteDataSource;
  CategoryRepoImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() {
    return remoteDataSource.getCategories();
  }
}
