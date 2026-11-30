import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController {
  ThemeController._internal();

  static final ThemeController instance = ThemeController._internal();

  static const String _key = 'dark_mode';

  final ValueNotifier<ThemeMode> themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.dark);

  Future<void> load() async {
    try {
      final bool? isDark = await SharedPreferencesAsync().getBool(_key);
      themeMode.value = (isDark ?? true) ? ThemeMode.dark : ThemeMode.light;
    } catch (e) {
      themeMode.value = ThemeMode.dark;
    }
  }

  Future<void> setDarkMode(bool isDark) async {
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
    try {
      await SharedPreferencesAsync().setBool(_key, isDark);
    } catch (e) {
      debugPrint('Could not save theme: $e');
    }
  }
}