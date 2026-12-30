import 'dart:async';

import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:e_commerce_app/features/favorites/presentation/cubit/favorites_cubit/favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._storage)
    : super(
        FavoritesState(productIds: _cleanIds(_storage.getFavoriteProductIds())),
      );

  final LocalStorageService _storage;

  static Set<String> _cleanIds(Iterable<String> ids) {
    final Set<String> clean = <String>{};
    for (final String id in ids) {
      final String trimmed = id.trim();
      if (trimmed.isNotEmpty) clean.add(trimmed);
    }
    return Set<String>.unmodifiable(clean);
  }

  bool isFavorite(String? productId) => state.contains(productId);

  void toggleFavorite(String? productId) {
    final String? id = _validId(productId);
    if (id == null) return;
    final Set<String> next = Set<String>.of(state.productIds);
    if (!next.remove(id)) next.add(id);
    _commit(next);
  }

  void addFavorite(String? productId) {
    final String? id = _validId(productId);
    if (id == null || state.productIds.contains(id)) return;
    _commit(Set<String>.of(state.productIds)..add(id));
  }

  void removeFavorite(String? productId) {
    final String? id = _validId(productId);
    if (id == null || !state.productIds.contains(id)) return;
    _commit(Set<String>.of(state.productIds)..remove(id));
  }

  String? _validId(String? productId) {
    final String id = productId?.trim() ?? '';
    return id.isEmpty ? null : id;
  }

  void _commit(Set<String> next) {
    final List<String> orderedIds = List<String>.unmodifiable(next);
    emit(FavoritesState(productIds: Set<String>.unmodifiable(next)));
    unawaited(_persist(orderedIds));
  }

  Future<void> _persist(List<String> ids) async {
    try {
      await _storage.setFavoriteProductIds(ids);
    } catch (_) {
      // Keeping the in-memory favorite state usable is more important than a
      // storage write failure on this device.
    }
  }
}
