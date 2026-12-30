import 'dart:convert';

import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/fixtures.dart';

void main() {
  test('round-trips cart lines through encode and decode', () {
    final List<CartItem> items = <CartItem>[
      CartItem(
        product: buildProduct(
          id: 'p1',
          name: 'Leather Tote',
          price: 129.5,
          coverPictureUrl: 'https://example.com/tote.jpg',
        ),
        quantity: 2,
      ),
      CartItem(
        product: buildProduct(id: 'p2', name: 'Watch', price: 96),
        quantity: 1,
      ),
    ];

    final String encoded = encodeCartSnapshot(items);
    final Map<String, dynamic> json =
        jsonDecode(encoded) as Map<String, dynamic>;
    expect(json['version'], 1);
    final List<dynamic> rawItems = json['items'] as List<dynamic>;
    expect(rawItems, hasLength(2));
    expect(
      (rawItems.first as Map<String, dynamic>).keys,
      containsAll(<String>[
        'productId',
        'quantity',
        'name',
        'price',
        'imageUrl',
      ]),
    );

    final List<CartItem> decoded = decodeCartSnapshot(encoded);
    expect(decoded, hasLength(2));
    expect(decoded[0].product.id, 'p1');
    expect(decoded[0].product.name, 'Leather Tote');
    expect(decoded[0].product.price, 129.5);
    expect(decoded[0].product.coverPictureUrl, 'https://example.com/tote.jpg');
    expect(decoded[0].quantity, 2);
    expect(decoded[0].totalPrice, 259.0);
    expect(decoded[1].product.id, 'p2');
    expect(decoded[1].product.name, 'Watch');
    expect(decoded[1].product.price, 96.0);
    expect(
      decoded[1].product.coverPictureUrl,
      'https://example.com/product.jpg',
    );
    expect(decoded[1].quantity, 1);
  });

  test('returns an empty list for corrupt, outdated, or invalid snapshots', () {
    const String validLine =
        '{"productId":"p1","quantity":1,"name":"A","price":10,"imageUrl":""}';
    final List<String> payloads = <String>[
      '',
      '   ',
      '{not json',
      '[]',
      '{"version":2,"items":[$validLine]}',
      '{"items":[$validLine]}',
      '{"version":1,"items":"nope"}',
      '{"version":1,"items":[{"productId":"","quantity":1,'
          '"name":"A","price":1,"imageUrl":""}]}',
      '{"version":1,"items":[{"productId":"p1","quantity":0,'
          '"name":"A","price":1,"imageUrl":""}]}',
      '{"version":1,"items":[{"productId":"p1","quantity":1.5,'
          '"name":"A","price":1,"imageUrl":""}]}',
      '{"version":1,"items":[{"productId":"p1","quantity":1,'
          '"name":2,"price":1,"imageUrl":""}]}',
      '{"version":1,"items":[{"productId":"p1","quantity":1,'
          '"name":"A","price":-1,"imageUrl":""}]}',
      '{"version":1,"items":[{"productId":"p1","quantity":1,'
          '"name":"A","price":1,"imageUrl":null}]}',
      '{"version":1,"items":[$validLine,$validLine]}',
    ];

    expect(decodeCartSnapshot(null), isEmpty);
    expect(decodeCartSnapshot('{"version":1,"items":[]}'), isEmpty);
    for (final String payload in payloads) {
      expect(decodeCartSnapshot(payload), isEmpty, reason: payload);
    }
  });
}
