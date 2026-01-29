import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/enums/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system);

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString('thememode');
    if (value != null) {
      switch (value) {
        case 'light':
          state = ThemeMode.light;
          break;
        case 'dark':
          state = ThemeMode.dark;
          break;
        case 'system':
        default:
          state = ThemeMode.system;
          break;
      }
    }
  }

  Future<void> setTheme(AppThemeMode mode) async {
    // final prefs = await SharedPreferences.getInstance();
    switch (mode) {
      case AppThemeMode.light:
        state = ThemeMode.light;
        // prefs.setString('thememode', 'light');

        break;
      case AppThemeMode.dark:
        state = ThemeMode.dark;
        // prefs.setString('thememode', 'dark');
        break;
      case AppThemeMode.system:
        state = ThemeMode.system;
        // prefs.setString('thememode', 'system');
        break;
    }
  }
}

final themeModeProvider =
    StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});
