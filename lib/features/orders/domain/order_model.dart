/// Immutable local order entities for the cash-on-delivery demo checkout.
class OrderItem {
  const OrderItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.imageUrl,
  });

  final String productId;
  final String name;
  final double price;
  final int quantity;
  final String imageUrl;

  double get lineTotal => price * quantity;
}

class OrderDelivery {
  const OrderDelivery({
    required this.fullName,
    required this.phone,
    required this.city,
    required this.address,
  });

  final String fullName;
  final String phone;
  final String city;
  final String address;
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.total,
    required this.delivery,
    this.status = placedStatus,
  });

  static const String placedStatus = 'Placed';

  final String id;
  final DateTime createdAt;
  final List<OrderItem> items;
  final double total;
  final OrderDelivery delivery;
  final String status;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
}
