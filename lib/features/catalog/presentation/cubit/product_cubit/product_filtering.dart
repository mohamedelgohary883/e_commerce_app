part of 'product_cubit.dart';

/// Applies the selected category, search text, and sort in API order first.
List<ProductModel> _filterAndSortProducts({
  required List<ProductModel> products,
  required String? selectedCategory,
  required String searchQuery,
  required ProductSort sort,
}) {
  final String query = searchQuery.trim();
  final String needle = query.toLowerCase();
  final List<int> indices = <int>[];

  for (int i = 0; i < products.length; i++) {
    final ProductModel product = products[i];
    if (selectedCategory != null &&
        !product.categories.any(
          (category) => normalizeCategory(category) == selectedCategory,
        )) {
      continue;
    }
    if (needle.isNotEmpty) {
      final String name = (product.name ?? '').toLowerCase();
      final String arabicName = (product.arabicName ?? '').toLowerCase();
      if (!name.contains(needle) && !arabicName.contains(needle)) continue;
    }
    indices.add(i);
  }

  if (sort != ProductSort.featured) {
    indices.sort((a, b) {
      final int comparison = _compareProducts(products[a], products[b], sort);
      return comparison != 0 ? comparison : a.compareTo(b);
    });
  }

  return <ProductModel>[for (final int index in indices) products[index]];
}

int _compareProducts(ProductModel a, ProductModel b, ProductSort sort) {
  return switch (sort) {
    ProductSort.featured => 0,
    ProductSort.priceLowToHigh => (a.price ?? 0).compareTo(b.price ?? 0),
    ProductSort.priceHighToLow => (b.price ?? 0).compareTo(a.price ?? 0),
    ProductSort.topRated => b.rating.compareTo(a.rating),
    ProductSort.biggestDiscount => b.discountPercentage.compareTo(
      a.discountPercentage,
    ),
  };
}
