import 'package:flutter/material.dart';

import 'storage_service.dart';

class ThemeService {
  ThemeService._();

  static final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);

  static Future<void> initialize() async {
    final darkMode = await StorageService.instance.getThemeMode();
    themeMode.value = darkMode ? ThemeMode.dark : ThemeMode.light;
  }

  static Future<void> setTheme(bool darkMode) async {
    await StorageService.instance.saveThemeMode(darkMode);
    themeMode.value = darkMode ? ThemeMode.dark : ThemeMode.light;
  }
}
