import 'package:e_commerce_app/core/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_local_storage.dart';

void main() {
  test('theme defaults to light and toggle persists through storage', () async {
    final FakeLocalStorageService storage = FakeLocalStorageService();
    final ThemeController controller = ThemeController(storage: storage);

    expect(controller.themeMode.value, ThemeMode.light);
    expect(controller.isDark, isFalse);

    await controller.toggle();
    expect(controller.themeMode.value, ThemeMode.dark);
    expect(controller.isDark, isTrue);
    expect(storage.darkMode, isTrue);
    expect(storage.darkModeWrites, 1);

    await controller.toggle();
    expect(controller.themeMode.value, ThemeMode.light);
    expect(storage.darkMode, isFalse);
    expect(storage.darkModeWrites, 2);
  });

  test('attachStorage restores a persisted dark preference', () {
    final FakeLocalStorageService storage = FakeLocalStorageService(
      darkMode: true,
    );
    final ThemeController controller = ThemeController()
      ..attachStorage(storage);

    expect(controller.themeMode.value, ThemeMode.dark);
    expect(controller.isDark, isTrue);
  });
}
