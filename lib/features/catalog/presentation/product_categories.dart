import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';

/// Distinct, trimmed, title-cased category labels from loaded products.
List<String> categoryLabelsFor(List<ProductModel> products) {
  final Map<String, String> labels = <String, String>{};
  for (final product in products) {
    for (final rawCategory in product.categories) {
      final trimmed = rawCategory.trim();
      if (trimmed.isEmpty) continue;
      labels.putIfAbsent(trimmed.toLowerCase(), () => _titleCase(trimmed));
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
