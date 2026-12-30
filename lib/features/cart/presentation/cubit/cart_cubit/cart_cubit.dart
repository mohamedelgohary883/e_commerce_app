import 'dart:async';
import 'dart:convert';

import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_snapshot_codec.dart';
part 'cart_state.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => (product.price ?? 0) * quantity;
}

class CartCubit extends Cubit<CartState> {
  CartCubit(this._storage) : super(CartInitial()) {
    _restore();
  }

  final LocalStorageService _storage;
  final List<CartItem> _items = [];

  void _restore() {
    final List<CartItem> restored = decodeCartSnapshot(
      _storage.getCartSnapshot(),
    );
    if (restored.isEmpty) return;
    _items.addAll(restored);
    emit(CartUpdated(List<CartItem>.unmodifiable(_items)));
  }

  void addToCart(ProductModel product, {int quantity = 1}) {
    final int amount = quantity < 1 ? 1 : quantity;
    final int index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );
    if (index != -1) {
      _items[index].quantity += amount;
    } else {
      _items.add(CartItem(product: product, quantity: amount));
    }
    _commit();
  }

  void removeFromCart(ProductModel product) {
    _items.removeWhere((item) => item.product.id == product.id);
    _commit();
  }

  void increaseQuantity(ProductModel product) {
    final int index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );
    if (index == -1) return;
    _items[index].quantity++;
    _commit();
  }

  void decreaseQuantity(ProductModel product) {
    final int index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );
    if (index == -1) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    _commit();
  }

  void clearCart() {
    _items.clear();
    _commit();
  }

  void _commit() {
    emit(CartUpdated(List<CartItem>.of(_items)));
    unawaited(_persist(encodeCartSnapshot(_items)));
  }

  Future<void> _persist(String snapshot) async {
    try {
      await _storage.setCartSnapshot(snapshot);
    } catch (_) {
      // Keep the in-memory cart usable if the local write fails.
    }
  }
}
