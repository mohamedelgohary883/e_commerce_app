part of 'orders_cubit.dart';

class OrdersState {
  const OrdersState({this.orders = const <OrderModel>[]});

  /// Saved orders, newest first.
  final List<OrderModel> orders;

  bool get isEmpty => orders.isEmpty;

  OrderModel? orderById(String? id) {
    if (id == null) return null;
    for (final OrderModel order in orders) {
      if (order.id == id) return order;
    }
    return null;
  }
}
