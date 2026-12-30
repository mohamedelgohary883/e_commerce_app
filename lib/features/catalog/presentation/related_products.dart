import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:e_commerce_app/features/catalog/presentation/product_categories.dart';

/// Picks up to [limit] catalog products sharing at least one category with
/// [current], excluding the current product and preserving catalog order.
List<ProductModel> selectRelatedProducts({
  required ProductModel current,
  required List<ProductModel> catalog,
  int limit = 10,
}) {
  if (limit <= 0) return const <ProductModel>[];
  final Set<String> currentCategories = current.categories
      .map(normalizeCategory)
      .where((category) => category.isNotEmpty)
      .toSet();
  if (currentCategories.isEmpty) return const <ProductModel>[];

  final String? currentId = current.id?.trim();
  final List<ProductModel> related = <ProductModel>[];
  for (final ProductModel product in catalog) {
    if (related.length >= limit) break;
    final String? productId = product.id?.trim();
    if (identical(product, current)) continue;
    if (currentId != null && currentId.isNotEmpty && productId == currentId) {
      continue;
    }
    final bool sharesCategory = product.categories.any((category) {
      final String key = normalizeCategory(category);
      return key.isNotEmpty && currentCategories.contains(key);
    });
    if (sharesCategory) related.add(product);
  }
  return List<ProductModel>.unmodifiable(related);
}
