import 'dart:convert';

import 'package:e_commerce_app/features/orders/domain/order_model.dart';

const int _orderSnapshotVersion = 1;

String encodeOrders(List<OrderModel> orders) {
  return jsonEncode(<String, dynamic>{
    'version': _orderSnapshotVersion,
    'orders': <Map<String, dynamic>>[
      for (final OrderModel order in orders) _encodeOrder(order),
    ],
  });
}

List<OrderModel> decodeOrders(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const <OrderModel>[];
  try {
    final dynamic decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) return const <OrderModel>[];
    if (decoded['version'] != _orderSnapshotVersion) {
      return const <OrderModel>[];
    }
    final dynamic rawOrders = decoded['orders'];
    if (rawOrders is! List) return const <OrderModel>[];
    final List<OrderModel> orders = <OrderModel>[];
    for (final dynamic rawOrder in rawOrders) {
      final OrderModel? order = _decodeOrder(rawOrder);
      if (order == null) return const <OrderModel>[];
      orders.add(order);
    }
    return orders;
  } catch (_) {
    return const <OrderModel>[];
  }
}

Map<String, dynamic> _encodeOrder(OrderModel order) {
  return <String, dynamic>{
    'id': order.id,
    'createdAt': order.createdAt.toIso8601String(),
    'items': <Map<String, dynamic>>[
      for (final OrderItem item in order.items)
        <String, dynamic>{
          'id': item.productId,
          'name': item.name,
          'price': item.price,
          'qty': item.quantity,
          'imageUrl': item.imageUrl,
        },
    ],
    'total': order.total,
    'delivery': <String, dynamic>{
      'fullName': order.delivery.fullName,
      'phone': order.delivery.phone,
      'city': order.delivery.city,
      'address': order.delivery.address,
    },
    'status': order.status,
  };
}

OrderModel? _decodeOrder(dynamic raw) {
  if (raw is! Map<String, dynamic>) return null;
  final dynamic id = raw['id'];
  final dynamic createdAtRaw = raw['createdAt'];
  final dynamic rawItems = raw['items'];
  final dynamic total = raw['total'];
  final dynamic rawDelivery = raw['delivery'];
  final dynamic status = raw['status'];

  if (id is! String || id.trim().isEmpty) return null;
  if (createdAtRaw is! String) return null;
  final DateTime? createdAt = DateTime.tryParse(createdAtRaw);
  if (createdAt == null) return null;
  if (rawItems is! List || rawItems.isEmpty) return null;
  if (total is! num || !total.isFinite || total < 0) return null;
  if (rawDelivery is! Map<String, dynamic>) return null;
  if (status is! String || status.trim().isEmpty) return null;

  final OrderDelivery? delivery = _decodeDelivery(rawDelivery);
  if (delivery == null) return null;

  final List<OrderItem> items = <OrderItem>[];
  for (final dynamic rawItem in rawItems) {
    final OrderItem? item = _decodeItem(rawItem);
    if (item == null) return null;
    items.add(item);
  }

  return OrderModel(
    id: id.trim(),
    createdAt: createdAt,
    items: List<OrderItem>.unmodifiable(items),
    total: total.toDouble(),
    delivery: delivery,
    status: status.trim(),
  );
}

OrderDelivery? _decodeDelivery(Map<String, dynamic> raw) {
  final dynamic fullName = raw['fullName'];
  final dynamic phone = raw['phone'];
  final dynamic city = raw['city'];
  final dynamic address = raw['address'];
  if (fullName is! String || fullName.trim().isEmpty) return null;
  if (phone is! String || phone.trim().isEmpty) return null;
  if (city is! String || city.trim().isEmpty) return null;
  if (address is! String || address.trim().isEmpty) return null;
  return OrderDelivery(
    fullName: fullName.trim(),
    phone: phone.trim(),
    city: city.trim(),
    address: address.trim(),
  );
}

OrderItem? _decodeItem(dynamic raw) {
  if (raw is! Map<String, dynamic>) return null;
  final dynamic productId = raw['id'];
  final dynamic name = raw['name'];
  final dynamic price = raw['price'];
  final dynamic quantity = raw['qty'];
  final dynamic imageUrl = raw['imageUrl'];
  if (productId is! String || productId.trim().isEmpty) return null;
  if (name is! String || name.trim().isEmpty) return null;
  if (price is! num || !price.isFinite || price < 0) return null;
  if (quantity is! int || quantity < 1) return null;
  if (imageUrl is! String) return null;
  return OrderItem(
    productId: productId.trim(),
    name: name.trim(),
    price: price.toDouble(),
    quantity: quantity,
    imageUrl: imageUrl,
  );
}
