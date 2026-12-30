import 'package:e_commerce_app/core/utils/json_parsers.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';

/// One page returned by the paginated products endpoint.
class ProductPage {
  const ProductPage({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.hasNextPage,
  });

  final List<ProductModel> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final bool hasNextPage;

  factory ProductPage.fromJson(Map<String, dynamic> json) {
    final List<ProductModel> items = (json['items'] as List<dynamic>)
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    final int itemCount = items.length;
    return ProductPage(
      items: items,
      page: parseIntOrNull(json['page']) ?? 1,
      pageSize: parseIntOrNull(json['pageSize']) ?? itemCount,
      totalCount: parseIntOrNull(json['totalCount']) ?? itemCount,
      hasNextPage: json['hasNextPage'] == true,
    );
  }
}
