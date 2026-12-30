import 'package:flutter/foundation.dart';

@immutable
class FavoritesState {
  const FavoritesState({this.productIds = const <String>{}});

  final Set<String> productIds;

  bool get isEmpty => productIds.isEmpty;

  bool contains(String? productId) {
    final String? id = productId?.trim();
    return id != null && id.isNotEmpty && productIds.contains(id);
  }
}
