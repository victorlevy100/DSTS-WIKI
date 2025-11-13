import 'package:flutter/material.dart';

abstract final class DstsweColor {
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color blackColor = Color(0xFF000000);
  static const Color primaryColor = Color(0xFF1591EA);
  static const Color secondaryColor = whiteColor;

  static const Color errorColor = Color(0xFFB00020);
  static const Color successColor = Color(0xFF00C853);

  // dark mode background color
  static const Color darkBgColor = Color(0xFF222222);

  // light mode background color
  static const Color lightBgColor = whiteColor;

  static const lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primaryColor,
    onPrimary: secondaryColor,
    secondary: secondaryColor,
    onSecondary: primaryColor,
    error: errorColor,
    onError: secondaryColor,
    surface: lightBgColor,
    onSurface: blackColor,
  );

  static const darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primaryColor,
    onPrimary: secondaryColor,
    secondary: secondaryColor,
    onSecondary: primaryColor,
    error: errorColor,
    onError: secondaryColor,
    surface: darkBgColor,
    onSurface: whiteColor,
  );
}
