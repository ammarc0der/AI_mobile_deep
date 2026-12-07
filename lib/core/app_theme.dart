import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF5046E5);
  static const Color background = Color(0xFFF5F6FA);
  static const Color dark = Color(0xFF0D111D);
  static const Color muted = Color(0xFF667085);
  static const Color track = Color(0xFFE4E7EC);

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(seedColor: primary),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: dark,
      centerTitle: false,
    ),
  );
}
