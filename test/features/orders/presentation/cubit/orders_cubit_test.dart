import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:e_commerce_app/features/orders/presentation/cubit/orders_cubit/orders_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_local_storage.dart';

const OrderDelivery _delivery = OrderDelivery(
  fullName: 'Alex Morgan',
  phone: '+20 100 000 0000',
  city: 'Cairo',
  address: '12 Nile Street',
);

const List<OrderItem> _items = <OrderItem>[
  OrderItem(
    productId: 'p1',
    name: 'Leather Tote',
    price: 40,
    quantity: 2,
    imageUrl: 'https://example.com/tote.jpg',
  ),
];

void main() {
  test(
    'placeOrder persists, lists newest first, and restores on relaunch',
    () async {
      final FakeLocalStorageService storage = FakeLocalStorageService();
      final OrdersCubit cubit = OrdersCubit(storage);
      addTearDown(cubit.close);

      final DateTime firstTime = DateTime(2026, 12, 30, 10);
      final OrderModel? first = await cubit.placeOrder(
        items: _items,
        delivery: _delivery,
        now: firstTime,
      );
      final OrderModel? second = await cubit.placeOrder(
        items: _items,
        delivery: _delivery,
        now: firstTime,
      );
      final OrderModel? third = await cubit.placeOrder(
        items: _items,
        delivery: _delivery,
        now: DateTime(2026, 12, 31, 9),
      );

      expect(first, isNotNull);
      expect(second, isNotNull);
      expect(third, isNotNull);
      expect(first!.id, startsWith('SHP-20261230-'));
      expect(second!.id, startsWith('SHP-20261230-'));
      expect(third!.id, startsWith('SHP-20261231-'));
      expect(<String>{first.id, second.id, third.id}, hasLength(3));
      expect(first.total, 80);
      expect(first.status, 'Placed');
      expect(cubit.state.orders.map((o) => o.id), <String>[
        third.id,
        second.id,
        first.id,
      ]);
      expect(storage.orderWrites, 3);
      expect(storage.ordersSnapshot, isNotNull);

      final OrdersCubit restored = OrdersCubit(storage);
      addTearDown(restored.close);
      expect(restored.state.orders.map((o) => o.id), <String>[
        third.id,
        second.id,
        first.id,
      ]);
      expect(restored.state.orderById(third.id)?.delivery.city, 'Cairo');
    },
  );

  test(
    'ignores empty items and falls back from corrupt stored snapshots',
    () async {
      final FakeLocalStorageService corrupt = FakeLocalStorageService(
        ordersSnapshot: '{bad json',
      );
      final OrdersCubit cubit = OrdersCubit(corrupt);
      addTearDown(cubit.close);
      expect(cubit.state.isEmpty, isTrue);

      final OrderModel? none = await cubit.placeOrder(
        items: const <OrderItem>[],
        delivery: _delivery,
      );
      expect(none, isNull);
      expect(corrupt.orderWrites, 0);
    },
  );
}
