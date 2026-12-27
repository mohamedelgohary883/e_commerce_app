part of 'cart_cubit.dart';

sealed class CartState {}

final class CartInitial extends CartState {}

final class CartUpdated extends CartState {
  final List<CartItem> items;
  CartUpdated(this.items);

  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice);

  int get totalCount => items.fold(0, (sum, item) => sum + item.quantity);
}
