import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';

/// Canonical key for matching a category case-insensitively and trimmed.
String normalizeCategory(String value) => value.trim().toLowerCase();

/// Nullable variant used by the `All` chip and category filters.
String? normalizeCategoryOrNull(String? value) {
  if (value == null) return null;
  final String normalized = normalizeCategory(value);
  return normalized.isEmpty ? null : normalized;
}

/// Distinct, trimmed, title-cased category labels from loaded products.
List<String> categoryLabelsFor(List<ProductModel> products) {
  final Map<String, String> labels = <String, String>{};
  for (final product in products) {
    for (final rawCategory in product.categories) {
      final trimmed = rawCategory.trim();
      if (trimmed.isEmpty) continue;
      labels.putIfAbsent(normalizeCategory(trimmed), () => _titleCase(trimmed));
    }
  }
  return labels.values.toList(growable: false);
}

String _titleCase(String value) {
  return value
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .map(
        (word) => '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
      )
      .join(' ');
}
