import 'package:e_commerce_app/core/errors/failure.dart';
import 'package:e_commerce_app/features/catalog/data/models/category_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class CategoryRepo {
  Future<Either<Failure, List<CategoryModel>>> getCategories();
}
