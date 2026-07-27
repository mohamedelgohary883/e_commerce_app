import 'package:e_commerce_app/domain/repo/category_repo.dart';
import 'package:e_commerce_app/infrastructure/models/category_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepo categoryRepo;
  CategoryCubit(this.categoryRepo) : super(CategoryInitial());

  Future<void> getCategories() async {
    if (state is CategorySuccess) return;
    emit(CategoryLoading());
    final result = await categoryRepo.getCategories();
    result.fold(
      (failure) => emit(CategoryFailure(failure.errMessage)),
      (categories) => emit(CategorySuccess(categories)),
    );
  }
}
