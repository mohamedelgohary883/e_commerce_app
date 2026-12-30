import 'package:e_commerce_app/core/storage/local_storage_service.dart';

class FakeLocalStorageService implements LocalStorageService {
  FakeLocalStorageService({
    this.favoriteIds = const <String>[],
    this.cartSnapshot,
    this.darkMode = false,
    this.ordersSnapshot,
    this.notificationsSnapshot,
  });

  bool onboardingSeen = false;
  List<String> favoriteIds;
  String? cartSnapshot;
  bool darkMode;
  String? ordersSnapshot;
  String? notificationsSnapshot;
  int favoriteWrites = 0;
  int cartWrites = 0;
  int darkModeWrites = 0;
  int orderWrites = 0;
  int notificationWrites = 0;

  @override
  bool isOnboardingSeen() => onboardingSeen;

  @override
  Future<void> setOnboardingSeen() async {
    onboardingSeen = true;
  }

  @override
  List<String> getFavoriteProductIds() => List<String>.of(favoriteIds);

  @override
  Future<void> setFavoriteProductIds(List<String> productIds) async {
    favoriteIds = List<String>.of(productIds);
    favoriteWrites++;
  }

  @override
  String? getCartSnapshot() => cartSnapshot;

  @override
  Future<void> setCartSnapshot(String snapshot) async {
    cartSnapshot = snapshot;
    cartWrites++;
  }

  @override
  bool isDarkMode() => darkMode;

  @override
  Future<void> setDarkMode(bool isDark) async {
    darkMode = isDark;
    darkModeWrites++;
  }

  @override
  String? getOrdersSnapshot() => ordersSnapshot;

  @override
  Future<void> setOrdersSnapshot(String snapshot) async {
    ordersSnapshot = snapshot;
    orderWrites++;
  }

  @override
  String? getNotificationsSnapshot() => notificationsSnapshot;

  @override
  Future<void> setNotificationsSnapshot(String snapshot) async {
    notificationsSnapshot = snapshot;
    notificationWrites++;
  }
}
