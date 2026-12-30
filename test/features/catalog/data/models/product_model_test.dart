import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProductModel.fromJson', () {
    test('parses a full payload including Arabic name and categories', () {
      final ProductModel product = ProductModel.fromJson(<String, dynamic>{
        'id': 'p1',
        'productCode': 'SKU-1',
        'name': 'Leather Tote',
        'arabicName': 'حقيبة جلدية',
        'description': 'Full grain leather tote',
        'coverPictureUrl': 'https://example.com/tote.jpg',
        'productPictures': <String>[
          'https://example.com/tote-side.jpg',
          'https://example.com/tote-back.jpg',
        ],
        'price': 129.5,
        'rating': 4.7,
        'reviewsCount': 12,
        'discountPercentage': 15.5,
        'stock': 7,
        'color': '  Tan  ',
        'categories': <String>['Bags', 'Leather'],
      });

      expect(product.id, 'p1');
      expect(product.productCode, 'SKU-1');
      expect(product.name, 'Leather Tote');
      expect(product.arabicName, 'حقيبة جلدية');
      expect(product.description, 'Full grain leather tote');
      expect(product.coverPictureUrl, 'https://example.com/tote.jpg');
      expect(product.productPictures, <String>[
        'https://example.com/tote.jpg',
        'https://example.com/tote-side.jpg',
        'https://example.com/tote-back.jpg',
      ]);
      expect(product.price, 129.5);
      expect(product.rating, 4.7);
      expect(product.reviewsCount, 12);
      expect(product.discountPercentage, 15.5);
      expect(product.stock, 7);
      expect(product.color, 'Tan');
      expect(product.categories, <String>['Bags', 'Leather']);
    });

    test('applies defaults when optional fields are missing', () {
      final ProductModel product = ProductModel.fromJson(<String, dynamic>{
        'id': 'p2',
        'name': 'Minimal',
      });

      expect(product.id, 'p2');
      expect(product.name, 'Minimal');
      expect(product.productCode, isNull);
      expect(product.arabicName, isNull);
      expect(product.description, isNull);
      expect(product.coverPictureUrl, isNull);
      expect(product.productPictures, isEmpty);
      expect(product.price, isNull);
      expect(product.rating, 0);
      expect(product.reviewsCount, 0);
      expect(product.discountPercentage, 0);
      expect(product.stock, 0);
      expect(product.color, isNull);
      expect(product.categories, isEmpty);
    });

    test('parses int, double, and string numeric values', () {
      final ProductModel intValues = ProductModel.fromJson(<String, dynamic>{
        'price': 100,
        'rating': '4',
        'reviewsCount': 12.4,
        'discountPercentage': 10,
        'stock': '9',
      });
      expect(intValues.price, 100.0);
      expect(intValues.rating, 4.0);
      expect(intValues.reviewsCount, 12);
      expect(intValues.discountPercentage, 10.0);
      expect(intValues.stock, 9);

      final ProductModel doubleValues = ProductModel.fromJson(<String, dynamic>{
        'price': 99.95,
        'rating': 4.5,
        'reviewsCount': 12.6,
        'discountPercentage': 7.25,
        'stock': 8.2,
      });
      expect(doubleValues.price, 99.95);
      expect(doubleValues.rating, 4.5);
      expect(doubleValues.reviewsCount, 13);
      expect(doubleValues.discountPercentage, 7.25);
      expect(doubleValues.stock, 8);

      final ProductModel stringValues = ProductModel.fromJson(<String, dynamic>{
        'price': '129.50',
        'rating': '4.7',
        'reviewsCount': '15',
        'discountPercentage': '12.5',
        'stock': '3',
      });
      expect(stringValues.price, 129.5);
      expect(stringValues.rating, 4.7);
      expect(stringValues.reviewsCount, 15);
      expect(stringValues.discountPercentage, 12.5);
      expect(stringValues.stock, 3);
    });

    test('falls back safely for invalid numeric values', () {
      final ProductModel product = ProductModel.fromJson(<String, dynamic>{
        'price': 'not-a-price',
        'rating': 'n/a',
        'reviewsCount': 'many',
        'discountPercentage': true,
        'stock': false,
      });

      expect(product.price, isNull);
      expect(product.rating, 0);
      expect(product.reviewsCount, 0);
      expect(product.discountPercentage, 0);
      expect(product.stock, 0);
    });

    test('parses string categories and drops invalid entries', () {
      final ProductModel mixed = ProductModel.fromJson(<String, dynamic>{
        'categories': <dynamic>['Bags', 42, null, 'Leather'],
      });
      expect(mixed.categories, <String>['Bags', 'Leather']);

      final ProductModel onlyInvalid = ProductModel.fromJson(<String, dynamic>{
        'categories': <dynamic>[1, 2, false],
      });
      expect(onlyInvalid.categories, isEmpty);

      final ProductModel nonList = ProductModel.fromJson(<String, dynamic>{
        'categories': 'Bags',
      });
      expect(nonList.categories, isEmpty);
    });
  });
}
