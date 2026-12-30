import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';

/// Loaded catalog, optionally carrying a partial-loading notice.
class ProductCatalogResult {
  const ProductCatalogResult({
    required this.products,
    required this.totalCount,
    this.partialMessage,
  });

  final List<ProductModel> products;
  final int totalCount;
  final String? partialMessage;

  bool get isPartial => partialMessage != null;
}
