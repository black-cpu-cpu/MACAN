import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF000000);
  static const Color primaryPurple = Color(0xFF6338F6);
  static const Color secondaryPurple = Color(0xFF4A25C7);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color textDarkGrey = Color(0xFF636366);
  static const Color divider = Color(0xFF1C1C1E);

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        primaryColor: primaryPurple,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          primary: primaryPurple,
          surface: background,
        ),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: primaryPurple,
          selectionColor: primaryPurple,
          selectionHandleColor: primaryPurple,
        ),
      );
}