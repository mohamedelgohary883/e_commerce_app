class ProductModel {
  String? id;
  String? productCode;
  String? name;
  String? description;
  String? coverPictureUrl;

  double? price;
  List<String> categories;

  ProductModel({
    this.id,
    this.productCode,
    this.name,
    this.description,
    this.coverPictureUrl,
    this.price,
    this.categories = const [],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as String?,
    productCode: json['productCode'] as String?,
    name: json['name'] as String?,
    description: json['description'] as String?,
    coverPictureUrl: json['coverPictureUrl'] as String?,
    price: json['price'] as double?,
    categories: _parseCategories(json['categories']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'productCode': productCode,
    'name': name,
    'description': description,
    'coverPictureUrl': coverPictureUrl,
    'price': price,
    'categories': categories,
  };
}

List<String> _parseCategories(dynamic value) {
  if (value is! List) return const [];
  return value.whereType<String>().toList(growable: false);
}
