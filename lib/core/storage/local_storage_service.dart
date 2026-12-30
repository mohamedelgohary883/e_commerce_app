import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorageService {
  Future<void> setOnboardingSeen();
  bool isOnboardingSeen();
  List<String> getFavoriteProductIds();
  Future<void> setFavoriteProductIds(List<String> productIds);
  String? getCartSnapshot();
  Future<void> setCartSnapshot(String snapshot);
}

class LocalStorageServiceImpl implements LocalStorageService {
  final SharedPreferences prefs;
  LocalStorageServiceImpl(this.prefs);

  static const _onboardingKey = 'onboarding_seen';
  static const _favoritesKey = 'shopora_favorite_product_ids_v1';
  static const _cartKey = 'shopora_cart_snapshot_v1';

  @override
  Future<void> setOnboardingSeen() => prefs.setBool(_onboardingKey, true);

  @override
  bool isOnboardingSeen() => prefs.getBool(_onboardingKey) ?? false;

  @override
  List<String> getFavoriteProductIds() {
    try {
      return List<String>.unmodifiable(
        prefs.getStringList(_favoritesKey) ?? const <String>[],
      );
    } catch (_) {
      return const <String>[];
    }
  }

  @override
  Future<void> setFavoriteProductIds(List<String> productIds) async {
    await prefs.setStringList(_favoritesKey, productIds);
  }

  @override
  String? getCartSnapshot() {
    try {
      return prefs.getString(_cartKey);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> setCartSnapshot(String snapshot) async {
    await prefs.setString(_cartKey, snapshot);
  }
}
