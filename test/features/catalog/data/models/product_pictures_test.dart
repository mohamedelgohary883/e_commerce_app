import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProductModel productPictures', () {
    test('falls back to the cover when empty or missing', () {
      final ProductModel missing = ProductModel.fromJson(<String, dynamic>{
        'coverPictureUrl': 'https://example.com/cover.jpg',
      });
      expect(missing.productPictures, <String>[
        'https://example.com/cover.jpg',
      ]);

      final ProductModel empty = ProductModel.fromJson(<String, dynamic>{
        'coverPictureUrl': 'https://example.com/cover.jpg',
        'productPictures': <dynamic>[],
      });
      expect(empty.productPictures, <String>['https://example.com/cover.jpg']);

      final ProductModel nullPictures = ProductModel.fromJson(<String, dynamic>{
        'coverPictureUrl': 'https://example.com/cover.jpg',
        'productPictures': null,
      });
      expect(nullPictures.productPictures, <String>[
        'https://example.com/cover.jpg',
      ]);
    });

    test('dedupes gallery images, keeps order, and prepends missing cover', () {
      final ProductModel product = ProductModel.fromJson(<String, dynamic>{
        'coverPictureUrl': ' https://example.com/cover.jpg ',
        'productPictures': <dynamic>[
          ' https://example.com/a.jpg ',
          'https://example.com/b.jpg',
          'https://example.com/a.jpg',
          '',
          '   ',
          42,
          null,
        ],
      });
      expect(product.productPictures, <String>[
        'https://example.com/cover.jpg',
        'https://example.com/a.jpg',
        'https://example.com/b.jpg',
      ]);

      final ProductModel coverFirst = ProductModel.fromJson(<String, dynamic>{
        'coverPictureUrl': 'https://example.com/cover.jpg',
        'productPictures': <String>[
          'https://example.com/cover.jpg',
          'https://example.com/a.jpg',
        ],
      });
      expect(coverFirst.productPictures, <String>[
        'https://example.com/cover.jpg',
        'https://example.com/a.jpg',
      ]);

      final ProductModel nonList = ProductModel.fromJson(<String, dynamic>{
        'coverPictureUrl': 'https://example.com/cover.jpg',
        'productPictures': 'https://example.com/a.jpg',
      });
      expect(nonList.productPictures, <String>[
        'https://example.com/cover.jpg',
      ]);
    });

    test('toJson round-trips resolved product pictures', () {
      final ProductModel product = ProductModel.fromJson(<String, dynamic>{
        'id': 'p3',
        'coverPictureUrl': 'https://example.com/cover.jpg',
        'productPictures': <String>['https://example.com/a.jpg'],
      });
      final ProductModel copy = ProductModel.fromJson(product.toJson());
      expect(copy.productPictures, <String>[
        'https://example.com/cover.jpg',
        'https://example.com/a.jpg',
      ]);
    });

    test('constructor resolves pictures for directly built products', () {
      final ProductModel product = ProductModel(
        coverPictureUrl: 'https://example.com/cover.jpg',
        productPictures: const <String>[
          'https://example.com/a.jpg',
          'https://example.com/cover.jpg',
        ],
      );
      expect(product.productPictures, <String>[
        'https://example.com/a.jpg',
        'https://example.com/cover.jpg',
      ]);

      final ProductModel coverOnly = ProductModel(
        coverPictureUrl: 'https://example.com/cover.jpg',
      );
      expect(coverOnly.productPictures, <String>[
        'https://example.com/cover.jpg',
      ]);

      final ProductModel empty = ProductModel();
      expect(empty.productPictures, isEmpty);
    });
  });
}
