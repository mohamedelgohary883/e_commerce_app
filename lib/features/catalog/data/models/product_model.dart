class ProductModel {
  String? id;
  String? productCode;
  String? name;
  String? arabicName;
  String? description;
  String? coverPictureUrl;

  double? price;
  double rating;
  int reviewsCount;
  double discountPercentage;
  int stock;
  String? color;
  List<String> categories;

  ProductModel({
    this.id,
    this.productCode,
    this.name,
    this.arabicName,
    this.description,
    this.coverPictureUrl,
    this.price,
    this.rating = 0,
    this.reviewsCount = 0,
    this.discountPercentage = 0,
    this.stock = 0,
    this.color,
    this.categories = const [],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as String?,
    productCode: json['productCode'] as String?,
    name: json['name'] as String?,
    arabicName: json['arabicName'] as String?,
    description: json['description'] as String?,
    coverPictureUrl: json['coverPictureUrl'] as String?,
    price: _toDouble(json['price']),
    rating: _toDouble(json['rating']) ?? 0,
    reviewsCount: _toInt(json['reviewsCount']) ?? 0,
    discountPercentage: _toDouble(json['discountPercentage']) ?? 0,
    stock: _toInt(json['stock']) ?? 0,
    color: (json['color'] as String?)?.trim(),
    categories: _parseCategories(json['categories']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'productCode': productCode,
    'name': name,
    'arabicName': arabicName,
    'description': description,
    'coverPictureUrl': coverPictureUrl,
    'price': price,
    'rating': rating,
    'reviewsCount': reviewsCount,
    'discountPercentage': discountPercentage,
    'stock': stock,
    'color': color,
    'categories': categories,
  };
}

double? _toDouble(dynamic value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

int? _toInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.round();
  if (value is String) return int.tryParse(value);
  return null;
}

List<String> _parseCategories(dynamic value) {
  if (value is! List) return const [];
  return value.whereType<String>().toList(growable: false);
}
