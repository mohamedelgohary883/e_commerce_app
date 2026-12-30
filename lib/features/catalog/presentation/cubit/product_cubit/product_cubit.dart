import 'dart:async';

import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/domain/repositories/product_repo.dart';
import 'package:e_commerce_app/features/catalog/presentation/product_categories.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_filtering.dart';
part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.productRepo) : super(ProductInitial());

  final ProductRepo productRepo;

  static const Duration searchDebounce = Duration(milliseconds: 300);

  Timer? _searchTimer;
  String _pendingQuery = '';

  Future<void> getProducts() async {
    if (state is ProductSuccess || state is ProductLoading) return;
    emit(ProductLoading());
    try {
      final result = await productRepo.getProducts();
      result.fold((failure) => emit(ProductFailure(failure.errMessage)), (
        catalog,
      ) {
        emit(
          _buildSuccess(
            products: catalog.products,
            categories: categoryLabelsFor(catalog.products),
            selectedCategory: null,
            searchQuery: _pendingQuery.trim(),
            sort: ProductSort.featured,
            partialMessage: catalog.partialMessage,
          ),
        );
      });
    } catch (e) {
      emit(ProductFailure(e.toString()));
    }
  }

  void setSearchQuery(String query) {
    _pendingQuery = query;
    _searchTimer?.cancel();
    _searchTimer = Timer(searchDebounce, _commitSearch);
  }

  void applySearchNow([String? query]) {
    if (query != null) _pendingQuery = query;
    _cancelSearchTimer();
    _commitSearch();
  }

  void clearSearch() {
    _pendingQuery = '';
    _cancelSearchTimer();
    _commitSearch();
  }

  void selectCategory(String? category) {
    final ProductSuccess? current = _currentSuccess;
    if (current == null) return;
    _cancelSearchTimer();
    emit(
      _rebuild(
        current,
        selectedCategory: normalizeCategoryOrNull(category),
        searchQuery: _pendingQuery.trim(),
        sort: current.sort,
      ),
    );
  }

  void selectSort(ProductSort sort) {
    final ProductSuccess? current = _currentSuccess;
    if (current == null) return;
    _cancelSearchTimer();
    emit(
      _rebuild(
        current,
        selectedCategory: current.selectedCategory,
        searchQuery: _pendingQuery.trim(),
        sort: sort,
      ),
    );
  }

  void clearFilters() {
    _pendingQuery = '';
    _cancelSearchTimer();
    final ProductSuccess? current = _currentSuccess;
    if (current == null) return;
    emit(
      _rebuild(
        current,
        selectedCategory: null,
        searchQuery: '',
        sort: current.sort,
      ),
    );
  }

  ProductSuccess? get _currentSuccess {
    final ProductState current = state;
    return current is ProductSuccess ? current : null;
  }

  void _cancelSearchTimer() {
    _searchTimer?.cancel();
    _searchTimer = null;
  }

  void _commitSearch() {
    final ProductSuccess? current = _currentSuccess;
    if (current == null) return;
    final String query = _pendingQuery.trim();
    if (query == current.searchQuery) return;
    emit(
      _rebuild(
        current,
        selectedCategory: current.selectedCategory,
        searchQuery: query,
        sort: current.sort,
      ),
    );
  }

  ProductSuccess _rebuild(
    ProductSuccess current, {
    required String? selectedCategory,
    required String searchQuery,
    required ProductSort sort,
  }) {
    return _buildSuccess(
      products: current.products,
      categories: current.categories,
      selectedCategory: selectedCategory,
      searchQuery: searchQuery,
      sort: sort,
      partialMessage: current.partialMessage,
    );
  }

  ProductSuccess _buildSuccess({
    required List<ProductModel> products,
    required List<String> categories,
    required String? selectedCategory,
    required String searchQuery,
    required ProductSort sort,
    required String? partialMessage,
  }) {
    final String query = searchQuery.trim();
    return ProductSuccess(
      products: products,
      visibleProducts: _filterAndSortProducts(
        products: products,
        selectedCategory: selectedCategory,
        searchQuery: query,
        sort: sort,
      ),
      categories: categories,
      selectedCategory: selectedCategory,
      searchQuery: query,
      sort: sort,
      partialMessage: partialMessage,
    );
  }

  @override
  Future<void> close() {
    _cancelSearchTimer();
    return super.close();
  }
}
