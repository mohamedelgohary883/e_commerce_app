import 'dart:convert';

import 'package:e_commerce_app/features/orders/data/order_codec.dart';
import 'package:e_commerce_app/features/orders/domain/order_code.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:flutter_test/flutter_test.dart';

OrderModel _order({
  String id = 'SHP-20261230-0042',
  String phone = '+20 100 000 0000',
  int qty = 2,
}) {
  return OrderModel(
    id: id,
    createdAt: DateTime(2026, 12, 30, 18, 45),
    items: <OrderItem>[
      OrderItem(
        productId: 'p1',
        name: 'Leather Tote',
        price: 129.5,
        quantity: qty,
        imageUrl: 'https://example.com/tote.jpg',
      ),
      const OrderItem(
        productId: 'p2',
        name: 'Watch',
        price: 96,
        quantity: 1,
        imageUrl: '',
      ),
    ],
    total: 129.5 * qty + 96,
    delivery: OrderDelivery(
      fullName: 'Alex Morgan',
      phone: phone,
      city: 'Alexandria',
      address: '12 Corniche Road, Apt 4',
    ),
  );
}

void main() {
  group('order codec', () {
    test('round-trips orders through versioned JSON', () {
      final List<OrderModel> original = <OrderModel>[
        _order(),
        _order(id: 'SHP-20261229-0007', qty: 1),
      ];

      final String encoded = encodeOrders(original);
      final Map<String, dynamic> json =
          jsonDecode(encoded) as Map<String, dynamic>;
      expect(json['version'], 1);
      final List<dynamic> rawOrders = json['orders'] as List<dynamic>;
      expect(rawOrders, hasLength(2));
      final Map<String, dynamic> firstOrder =
          rawOrders.first as Map<String, dynamic>;
      expect(firstOrder['id'], 'SHP-20261230-0042');
      expect(firstOrder['status'], 'Placed');
      expect(firstOrder['total'], 355.0);
      final List<dynamic> rawItems = firstOrder['items'] as List<dynamic>;
      final Map<String, dynamic> firstItem =
          rawItems.first as Map<String, dynamic>;
      expect(firstItem['id'], 'p1');
      expect(firstItem['name'], 'Leather Tote');
      expect(firstItem['price'], 129.5);
      expect(firstItem['qty'], 2);
      expect(firstItem['imageUrl'], 'https://example.com/tote.jpg');
      final Map<String, dynamic> delivery =
          firstOrder['delivery'] as Map<String, dynamic>;
      expect(delivery['fullName'], 'Alex Morgan');
      expect(delivery['phone'], '+20 100 000 0000');
      expect(delivery['city'], 'Alexandria');
      expect(delivery['address'], '12 Corniche Road, Apt 4');

      final List<OrderModel> decoded = decodeOrders(encoded);
      expect(decoded, hasLength(2));
      final OrderModel restored = decoded.first;
      expect(restored.id, original.first.id);
      expect(restored.createdAt, original.first.createdAt);
      expect(restored.total, original.first.total);
      expect(restored.status, OrderModel.placedStatus);
      expect(restored.itemCount, 3);
      expect(restored.items, hasLength(2));
      expect(restored.items.first.productId, 'p1');
      expect(restored.items.first.lineTotal, 259.0);
      expect(restored.delivery.phone, '+20 100 000 0000');
      expect(decoded.last.id, 'SHP-20261229-0007');
    });

    test('accepts a valid empty orders list', () {
      expect(
        decodeOrders(
          jsonEncode(<String, dynamic>{'version': 1, 'orders': <dynamic>[]}),
        ),
        isEmpty,
      );
    });

    test('falls back to an empty list for corrupt or invalid snapshots', () {
      final List<String?> corrupt = <String?>[
        null,
        '',
        'not json at all',
        '[]',
        '{"version": 2, "orders": []}',
        '{"version": 1, "orders": {}}',
        '{"version": 1, "orders": [{"id": ""}]}',
        '{"version": 1, "orders": [{"id": "SHP-1"}]}',
        jsonEncode(<String, dynamic>{
          'version': 1,
          'orders': <dynamic>[
            <String, dynamic>{
              'id': 'SHP-1',
              'createdAt': '2026-12-30T18:45:00.000',
              'items': <dynamic>[],
              'total': 10,
              'delivery': <String, dynamic>{
                'fullName': 'Alex',
                'phone': '1234567',
                'city': 'Cairo',
                'address': 'Street 1',
              },
              'status': 'Placed',
            },
          ],
        }),
        jsonEncode(<String, dynamic>{
          'version': 1,
          'orders': <dynamic>[
            <String, dynamic>{
              'id': 'SHP-1',
              'createdAt': '2026-12-30T18:45:00.000',
              'items': <dynamic>[
                <String, dynamic>{
                  'id': 'p1',
                  'name': 'Tote',
                  'price': 10,
                  'qty': 0,
                  'imageUrl': '',
                },
              ],
              'total': 10,
              'delivery': <String, dynamic>{
                'fullName': 'Alex',
                'phone': '1234567',
                'city': 'Cairo',
                'address': 'Street 1',
              },
              'status': 'Placed',
            },
          ],
        }),
      ];

      for (final String? raw in corrupt) {
        expect(decodeOrders(raw), isEmpty, reason: 'raw snapshot: $raw');
      }
    });
  });

  test('buildOrderCode produces SHP-YYYYMMDD-XXXX codes', () {
    final String code = buildOrderCode(DateTime(2026, 3, 7, 9, 5));
    expect(RegExp(r'^SHP-20260307-\d{4}$').hasMatch(code), isTrue);
  });
}
