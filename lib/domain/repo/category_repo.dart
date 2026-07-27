import 'package:e_commerce_app/core/network/failure.dart';
import 'package:e_commerce_app/infrastructure/models/category_model.dart';
import 'package:fpdart/fpdart.dart';

abstract class CategoryRepo {
  Future<Either<Failure, List<CategoryModel>>> getCategories();
}
