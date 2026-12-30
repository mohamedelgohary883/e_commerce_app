import 'package:e_commerce_app/core/storage/local_storage_service.dart';

class FakeLocalStorageService implements LocalStorageService {
  FakeLocalStorageService({
    this.favoriteIds = const <String>[],
    this.cartSnapshot,
  });

  bool onboardingSeen = false;
  List<String> favoriteIds;
  String? cartSnapshot;
  int favoriteWrites = 0;
  int cartWrites = 0;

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
}
