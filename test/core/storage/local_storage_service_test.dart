import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('orders snapshot persists under shopora_orders_v1', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final LocalStorageServiceImpl storage = LocalStorageServiceImpl(prefs);

    expect(storage.getOrdersSnapshot(), isNull);
    await storage.setOrdersSnapshot('{"version":1,"orders":[]}');
    expect(storage.getOrdersSnapshot(), '{"version":1,"orders":[]}');
    expect(prefs.getString('shopora_orders_v1'), '{"version":1,"orders":[]}');
  });
}
