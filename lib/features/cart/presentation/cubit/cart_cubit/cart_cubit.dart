import 'package:e_commerce_app/features/catalog/data/models/product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_state.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => (product.price ?? 0) * quantity;
}

class CartCubit extends Cubit<CartState> {
  final List<CartItem> _items = [];

  CartCubit() : super(CartInitial());

  void addToCart(ProductModel product, {int quantity = 1}) {
    final int amount = quantity < 1 ? 1 : quantity;
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _items[index].quantity += amount;
    } else {
      _items.add(CartItem(product: product, quantity: amount));
    }
    emit(CartUpdated(List.of(_items)));
  }

  void removeFromCart(ProductModel product) {
    _items.removeWhere((item) => item.product.id == product.id);
    emit(CartUpdated(List.of(_items)));
  }

  void increaseQuantity(ProductModel product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _items[index].quantity++;
      emit(CartUpdated(List.of(_items)));
    }
  }

  void decreaseQuantity(ProductModel product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      emit(CartUpdated(List.of(_items)));
    }
  }
}
