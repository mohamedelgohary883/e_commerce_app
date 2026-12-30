import 'package:e_commerce_app/features/cart/presentation/cubit/cart_cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/fake_local_storage.dart';
import '../../../../../helpers/fixtures.dart';

ProductModel _product(String id, double price, {String? imageUrl}) {
  return buildProduct(
    id: id,
    name: 'Product $id',
    price: price,
    coverPictureUrl: imageUrl ?? 'https://example.com/$id.jpg',
  );
}

void main() {
  late FakeLocalStorageService storage;
  late CartCubit cubit;

  setUp(() {
    storage = FakeLocalStorageService();
    cubit = CartCubit(storage);
  });

  tearDown(() async {
    await cubit.close();
  });

  test('add merges matching products and accumulates quantities', () {
    final ProductModel first = _product('p1', 10);
    final ProductModel second = _product('p2', 20.5);

    cubit.addToCart(first, quantity: 2);
    cubit.addToCart(first, quantity: 3);
    cubit.addToCart(second, quantity: 0);

    final CartUpdated state = cubit.state as CartUpdated;
    expect(state.items, hasLength(2));
    expect(state.items.first.product.id, 'p1');
    expect(state.items.first.quantity, 5);
    expect(state.items.last.product.id, 'p2');
    expect(state.items.last.quantity, 1);
    expect(state.totalCount, 6);
    expect(state.totalPrice, 70.5);
  });

  test('increment and decrement adjust quantities down to one', () {
    final ProductModel item = _product('p1', 12.5);
    cubit.addToCart(item);

    cubit.increaseQuantity(item);
    cubit.increaseQuantity(item);
    expect((cubit.state as CartUpdated).items.single.quantity, 3);

    cubit.decreaseQuantity(item);
    expect((cubit.state as CartUpdated).items.single.quantity, 2);
    cubit.decreaseQuantity(item);
    expect((cubit.state as CartUpdated).items.single.quantity, 1);
  });

  test('decrementing at one removes the line (current behavior)', () {
    final ProductModel item = _product('p1', 12.5);
    cubit.addToCart(item);

    // The cart UI disables minus at one, but the cubit removes the line
    // when called directly instead of keeping quantity pinned at one.
    cubit.decreaseQuantity(item);
    final CartUpdated state = cubit.state as CartUpdated;
    expect(state.items, isEmpty);
    expect(state.totalCount, 0);
    expect(state.totalPrice, 0);
  });

  test('remove and clear update lines and totals', () {
    final ProductModel first = _product('p1', 12.5);
    final ProductModel second = _product('p2', 7.25);
    cubit.addToCart(first, quantity: 2);
    cubit.addToCart(second, quantity: 3);

    CartUpdated state = cubit.state as CartUpdated;
    expect(state.totalCount, 5);
    expect(state.totalPrice, 46.75);

    cubit.removeFromCart(first);
    state = cubit.state as CartUpdated;
    expect(state.items, hasLength(1));
    expect(state.items.single.product.id, 'p2');
    expect(state.totalCount, 3);
    expect(state.totalPrice, 21.75);

    cubit.clearCart();
    state = cubit.state as CartUpdated;
    expect(state.items, isEmpty);
    expect(state.totalCount, 0);
    expect(state.totalPrice, 0);
  });

  test('persists snapshots and restores them in a new cubit', () async {
    final ProductModel item = _product(
      'p1',
      129.5,
      imageUrl: 'https://example.com/tote.jpg',
    );
    cubit.addToCart(item, quantity: 2);
    await pumpEventQueue();

    expect(storage.cartWrites, 1);
    expect(storage.cartSnapshot, isNotNull);

    final CartCubit restored = CartCubit(storage);
    addTearDown(restored.close);
    final CartUpdated state = restored.state as CartUpdated;
    expect(state.items, hasLength(1));

    final CartItem line = state.items.single;
    expect(line.product.id, 'p1');
    expect(line.product.name, 'Product p1');
    expect(line.product.price, 129.5);
    expect(line.product.coverPictureUrl, 'https://example.com/tote.jpg');
    expect(line.quantity, 2);
    expect(state.totalCount, 2);
    expect(state.totalPrice, 259.0);
    expect(storage.cartWrites, 1);
  });

  test(
    'falls back to an empty cart for corrupt or outdated snapshots',
    () async {
      final List<String> snapshots = <String>[
        '{not-json',
        '{"version":2,"items":[]}',
        '{"version":1,"items":[{"productId":"p1","quantity":0,'
            '"name":"A","price":1,"imageUrl":""}]}',
      ];

      for (final String snapshot in snapshots) {
        final FakeLocalStorageService corrupt = FakeLocalStorageService(
          cartSnapshot: snapshot,
        );
        final CartCubit restored = CartCubit(corrupt);
        expect(restored.state, isA<CartInitial>(), reason: snapshot);
        await restored.close();
      }
    },
  );
}
