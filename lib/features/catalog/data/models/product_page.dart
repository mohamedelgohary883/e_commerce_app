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
      page: _toInt(json['page']) ?? 1,
      pageSize: _toInt(json['pageSize']) ?? itemCount,
      totalCount: _toInt(json['totalCount']) ?? itemCount,
      hasNextPage: json['hasNextPage'] == true,
    );
  }
}

int? _toInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.round();
  if (value is String) return int.tryParse(value);
  return null;
}
