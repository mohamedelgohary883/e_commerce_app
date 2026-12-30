part of 'product_cubit.dart';

enum ProductSort {
  featured('Featured'),
  priceLowToHigh('Price: low to high'),
  priceHighToLow('Price: high to low'),
  topRated('Top rated'),
  biggestDiscount('Biggest discount');

  const ProductSort(this.label);

  final String label;
}

@immutable
sealed class ProductState {
  const ProductState();
}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductSuccess extends ProductState {
  const ProductSuccess({
    required this.products,
    required this.visibleProducts,
    required this.categories,
    required this.selectedCategory,
    required this.searchQuery,
    required this.sort,
    this.partialMessage,
  });

  /// Every loaded product in API order.
  final List<ProductModel> products;

  /// Filtered and sorted products currently shown in the grid.
  final List<ProductModel> visibleProducts;

  /// Title-cased categories derived from the loaded catalog.
  final List<String> categories;

  /// Normalized selected category key, or null when `All` is selected.
  final String? selectedCategory;

  /// Applied, trimmed search query.
  final String searchQuery;

  final ProductSort sort;

  /// Non-null when only part of the catalog could be loaded.
  final String? partialMessage;

  bool get isPartial => partialMessage != null;

  bool get hasActiveFilters =>
      selectedCategory != null || searchQuery.isNotEmpty;
}

final class ProductFailure extends ProductState {
  const ProductFailure(this.errorMessage);

  final String errorMessage;
}
