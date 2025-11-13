import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/themes/app_color.dart';
import 'package:flutter/material.dart';

sealed class AppTheme {
  static ThemeData _buildTheme(ColorScheme scheme) {
    final textTheme = TextTheme(
      bodyMedium: TextStyle(color: scheme.onSurface, fontSize: 14),
      titleMedium: TextStyle(
        color: scheme.onSurface,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );

  final inputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: scheme.surface,
    hintStyle: TextStyle(color: Colors.grey.shade600),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: scheme.primary),
      borderRadius: BorderRadius.circular(12),
    ),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );

  final elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(backgroundColor: scheme.primary),
  );

  final tabBarTheme = TabBarThemeData(
    unselectedLabelColor: Colors.black.withValues(alpha: 0.5),
    labelColor: scheme.secondary,
  );

  final appBarTheme = AppBarTheme(
    backgroundColor: scheme.primary,
    titleTextStyle: TextStyle(color: scheme.secondary, fontSize: 16),
  );

  final switchTheme = SwitchThemeData(
    trackColor: WidgetStateProperty.all(scheme.secondary),
    thumbColor: WidgetStatePropertyAll(scheme.primary),
  );

  return ThemeData(
    brightness: scheme.brightness,
    colorScheme: scheme,
    fontFamily: 'Roboto',
    textTheme: textTheme,
    inputDecorationTheme: inputDecorationTheme,
    elevatedButtonTheme: elevatedButtonTheme,
    tabBarTheme: tabBarTheme,
    appBarTheme: appBarTheme,
    scaffoldBackgroundColor: scheme.surface,
    switchTheme: switchTheme,
  );

  }

  static final ThemeData lightTheme = _buildTheme(DstsweColor.lightColorScheme);

  static ThemeData darkTheme = _buildTheme(DstsweColor.darkColorScheme);
}
