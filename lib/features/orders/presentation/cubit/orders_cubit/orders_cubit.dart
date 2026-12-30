import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/features/orders/data/order_codec.dart';
import 'package:e_commerce_app/features/orders/domain/order_code.dart';
import 'package:e_commerce_app/features/orders/domain/order_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'orders_state.dart';

/// Local order history persisted per device in SharedPreferences.
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._storage) : super(const OrdersState()) {
    _restore();
  }

  final LocalStorageService _storage;

  void _restore() {
    final List<OrderModel> restored = decodeOrders(
      _storage.getOrdersSnapshot(),
    );
    if (restored.isEmpty) return;
    emit(OrdersState(orders: List<OrderModel>.unmodifiable(restored)));
  }

  Future<OrderModel?> placeOrder({
    required List<OrderItem> items,
    required OrderDelivery delivery,
    DateTime? now,
  }) async {
    if (items.isEmpty) return null;
    final DateTime timestamp = now ?? DateTime.now();
    final double total = items.fold<double>(
      0,
      (sum, item) => sum + item.lineTotal,
    );
    final OrderModel order = OrderModel(
      id: _uniqueCode(timestamp),
      createdAt: timestamp,
      items: List<OrderItem>.unmodifiable(items),
      total: total,
      delivery: delivery,
    );
    final List<OrderModel> next = <OrderModel>[order, ...state.orders];
    emit(OrdersState(orders: List<OrderModel>.unmodifiable(next)));
    try {
      await _storage.setOrdersSnapshot(encodeOrders(next));
    } catch (_) {
      // Keep the in-memory order visible if the local write fails.
    }
    return order;
  }

  String _uniqueCode(DateTime timestamp) {
    DateTime candidate = timestamp;
    for (int attempt = 0; attempt < 10000; attempt++) {
      final String code = buildOrderCode(candidate);
      if (state.orderById(code) == null) return code;
      candidate = timestamp.add(Duration(milliseconds: attempt + 1));
    }
    return buildOrderCode(timestamp);
  }
}
