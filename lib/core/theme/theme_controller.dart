import 'package:e_commerce_app/core/storage/local_storage_service.dart';
import 'package:flutter/material.dart';

/// Owns the app-wide light/dark preference and persists changes locally.
class ThemeController {
  ThemeController({this.storage});

  /// Shared app controller; widget tests fall back to in-memory light mode.
  static final ThemeController instance = ThemeController();

  final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(
    ThemeMode.light,
  );

  LocalStorageService? storage;

  bool get isDark => themeMode.value == ThemeMode.dark;

  /// Loads the persisted preference; first run defaults to light.
  void attachStorage(LocalStorageService value) {
    storage = value;
    themeMode.value = value.isDarkMode() ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggle() async {
    final bool next = !isDark;
    themeMode.value = next ? ThemeMode.dark : ThemeMode.light;
    await storage?.setDarkMode(next);
  }
}
