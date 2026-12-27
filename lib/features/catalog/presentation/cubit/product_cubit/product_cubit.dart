import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepo productRepo;
  ProductCubit(this.productRepo) : super(ProductInitial());

  Future<void> getProducts() async {
    if (state is ProductSuccess) return;
    emit(ProductLoading());
    try {
      final result = await productRepo.getProducts();
      result.fold(
        (failure) => emit(ProductFailure(failure.errMessage)),
        (products) => emit(ProductSuccess(products)),
      );
    } catch (e) {
      emit(ProductFailure(e.toString()));
    }
  }
}
