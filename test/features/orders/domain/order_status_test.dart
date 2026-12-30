import 'package:e_commerce_app/features/orders/domain/order_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('deriveOrderStatus', () {
    final DateTime placedAt = DateTime(2026, 12, 30, 12);

    OrderStatus at(Duration age) =>
        deriveOrderStatus(placedAt, now: placedAt.add(age));

    test('returns Placed from 0 up to but excluding 1 hour', () {
      expect(at(Duration.zero), OrderStatus.placed);
      expect(at(const Duration(minutes: 59, seconds: 59)), OrderStatus.placed);
      expect(
        deriveOrderStatus(
          placedAt,
          now: placedAt.subtract(const Duration(minutes: 1)),
        ),
        OrderStatus.placed,
      );
    });

    test('returns Preparing from 1 hour up to but excluding 24 hours', () {
      expect(at(const Duration(hours: 1)), OrderStatus.preparing);
      expect(
        at(const Duration(hours: 23, minutes: 59, seconds: 59)),
        OrderStatus.preparing,
      );
    });

    test('returns On the way from 24 hours up to but excluding 48 hours', () {
      expect(at(const Duration(hours: 24)), OrderStatus.onTheWay);
      expect(
        at(const Duration(hours: 47, minutes: 59, seconds: 59)),
        OrderStatus.onTheWay,
      );
    });

    test('returns Delivered from 48 hours onward', () {
      expect(at(const Duration(hours: 48)), OrderStatus.delivered);
      expect(at(const Duration(hours: 72)), OrderStatus.delivered);
    });

    test('exposes the four stage labels', () {
      expect(OrderStatus.values.map((s) => s.label), <String>[
        'Placed',
        'Preparing',
        'On the way',
        'Delivered',
      ]);
    });
  });
}
