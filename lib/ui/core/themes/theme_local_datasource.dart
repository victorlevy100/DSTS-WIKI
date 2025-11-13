import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kIsLightThemeKey = 'IS_LIGHT_THEME_KEY';

abstract class ThemeLocalDataSource {
  Future<ThemeMode?> load();
  Future<void> save(ThemeMode mode);
}

final class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  @override
  Future<ThemeMode?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final isLight = prefs.getBool(_kIsLightThemeKey);
    if (isLight == null) return null;
    return isLight ? ThemeMode.light : ThemeMode.dark;
  }

  @override
  Future<void> save(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kIsLightThemeKey, mode == ThemeMode.light);
  }
}
