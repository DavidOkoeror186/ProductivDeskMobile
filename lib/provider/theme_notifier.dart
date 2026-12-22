import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productiv_mobile/enums/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Loaded once in main() and injected with an override, so reads are sync.
final sharedPreferencesProvider = Provider<SharedPreferences>(
    (_) => throw UnimplementedError('Override sharedPreferencesProvider in main()'));

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier(this._prefs) : super(_read(_prefs));

  final SharedPreferences _prefs;
  static const _key = 'thememode';

  static ThemeMode _read(SharedPreferences prefs) {
    switch (prefs.getString(_key)) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setTheme(AppThemeMode mode) async {
    state = switch (mode) {
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark => ThemeMode.dark,
      AppThemeMode.system => ThemeMode.system,
    };
    await _prefs.setString(_key, mode.name);
  }
}

final themeModeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>(
    (ref) => ThemeNotifier(ref.watch(sharedPreferencesProvider)));

/// Whether the onboarding carousel has been completed or skipped.
class OnboardingSeenNotifier extends StateNotifier<bool> {
  OnboardingSeenNotifier(this._prefs) : super(_prefs.getBool(_key) ?? false);

  final SharedPreferences _prefs;
  static const _key = 'onboardingSeen';

  Future<void> markSeen() async {
    state = true;
    await _prefs.setBool(_key, true);
  }
}

final onboardingSeenProvider = StateNotifierProvider<OnboardingSeenNotifier, bool>(
    (ref) => OnboardingSeenNotifier(ref.watch(sharedPreferencesProvider)));
