import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/cubit/product_cubit/product_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final ProductRepo productRepo;
  final ProductCubit productCubit;

  ProductDetailsCubit(this.productRepo, this.productCubit)
    : super(ProductDetailsInitial());

  Future<void> getProductDetails(String id) async {
    if (productCubit.state is! ProductSuccess) {
      emit(ProductDetailsFailure('Products are not loaded yet.'));
      return;
    }

    emit(ProductDetailsLoading());

    final result = await productRepo.getProductById(id);
    result.fold(
      (failure) => emit(ProductDetailsFailure(failure.errMessage)),
      (product) => emit(ProductDetailsSuccess(product)),
    );
  }
}
