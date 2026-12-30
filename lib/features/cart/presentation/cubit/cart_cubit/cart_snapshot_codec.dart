part of 'cart_cubit.dart';

const int _cartSnapshotVersion = 1;

String encodeCartSnapshot(Iterable<CartItem> items) {
  return jsonEncode(<String, dynamic>{
    'version': _cartSnapshotVersion,
    'items': <Map<String, dynamic>>[
      for (final CartItem item in items)
        <String, dynamic>{
          'productId': item.product.id ?? '',
          'quantity': item.quantity,
          'name': item.product.name ?? '',
          'price': item.product.price ?? 0,
          'imageUrl': item.product.coverPictureUrl ?? '',
        },
    ],
  });
}

List<CartItem> decodeCartSnapshot(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const <CartItem>[];
  try {
    final dynamic decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) return const <CartItem>[];
    if (decoded['version'] != _cartSnapshotVersion) {
      return const <CartItem>[];
    }
    final dynamic rawItems = decoded['items'];
    if (rawItems is! List) return const <CartItem>[];

    final List<CartItem> items = <CartItem>[];
    final Set<String> ids = <String>{};
    for (final dynamic rawLine in rawItems) {
      final CartItem? line = _decodeCartLine(rawLine);
      if (line == null || !ids.add(line.product.id!)) {
        return const <CartItem>[];
      }
      items.add(line);
    }
    return items;
  } catch (_) {
    return const <CartItem>[];
  }
}

CartItem? _decodeCartLine(dynamic rawLine) {
  if (rawLine is! Map<String, dynamic>) return null;
  final dynamic id = rawLine['productId'];
  final dynamic quantity = rawLine['quantity'];
  final dynamic name = rawLine['name'];
  final dynamic price = rawLine['price'];
  final dynamic imageUrl = rawLine['imageUrl'];

  if (id is! String || id.trim().isEmpty) return null;
  if (quantity is! int || quantity < 1) return null;
  if (name is! String || imageUrl is! String) return null;
  if (price is! num || !price.isFinite || price < 0) return null;

  return CartItem(
    product: ProductModel(
      id: id.trim(),
      name: name,
      price: price.toDouble(),
      coverPictureUrl: imageUrl,
    ),
    quantity: quantity,
  );
}
