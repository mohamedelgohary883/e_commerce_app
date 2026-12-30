import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';

ProductModel buildProduct({
  String? id = 'p1',
  String? productCode,
  String? name = 'Test Product',
  String? arabicName,
  String? description,
  String? coverPictureUrl = 'https://example.com/product.jpg',
  List<String> productPictures = const <String>[],
  double? price = 100,
  double rating = 0,
  int reviewsCount = 0,
  double discountPercentage = 0,
  int stock = 0,
  String? color,
  List<String> categories = const <String>[],
}) {
  return ProductModel(
    id: id,
    productCode: productCode,
    name: name,
    arabicName: arabicName,
    description: description,
    coverPictureUrl: coverPictureUrl,
    productPictures: productPictures,
    price: price,
    rating: rating,
    reviewsCount: reviewsCount,
    discountPercentage: discountPercentage,
    stock: stock,
    color: color,
    categories: categories,
  );
}
