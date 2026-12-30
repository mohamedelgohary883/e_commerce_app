import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorageService {
  Future<void> setOnboardingSeen();
  bool isOnboardingSeen();
  List<String> getFavoriteProductIds();
  Future<void> setFavoriteProductIds(List<String> productIds);
  String? getCartSnapshot();
  Future<void> setCartSnapshot(String snapshot);
  bool isDarkMode();
  Future<void> setDarkMode(bool isDark);
  String? getOrdersSnapshot();
  Future<void> setOrdersSnapshot(String snapshot);
  String? getNotificationsSnapshot();
  Future<void> setNotificationsSnapshot(String snapshot);
}

class LocalStorageServiceImpl implements LocalStorageService {
  final SharedPreferences prefs;
  LocalStorageServiceImpl(this.prefs);

  static const _onboardingKey = 'onboarding_seen';
  static const _favoritesKey = 'shopora_favorite_product_ids_v1';
  static const _cartKey = 'shopora_cart_snapshot_v1';
  static const _themeKey = 'shopora_theme_mode_v1';
  static const _ordersKey = 'shopora_orders_v1';
  static const _notificationsKey = 'shopora_notifications_v1';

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

  @override
  bool isDarkMode() {
    try {
      return prefs.getString(_themeKey) == 'dark';
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> setDarkMode(bool isDark) async {
    await prefs.setString(_themeKey, isDark ? 'dark' : 'light');
  }

  @override
  String? getOrdersSnapshot() {
    try {
      return prefs.getString(_ordersKey);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> setOrdersSnapshot(String snapshot) async {
    await prefs.setString(_ordersKey, snapshot);
  }

  @override
  String? getNotificationsSnapshot() {
    try {
      return prefs.getString(_notificationsKey);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> setNotificationsSnapshot(String snapshot) async {
    await prefs.setString(_notificationsKey, snapshot);
  }
}
