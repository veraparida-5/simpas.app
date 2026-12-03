import 'package:flutter/material.dart';

class AppTheme {
  static const background = Color(0xFFE9EEF5);
  static const primary = Color(0xFF5B67F1);
  static const secondary = Color(0xFF7B86F8);
  static const textPrimary = Color(0xFF273043);
  static const textSecondary = Color(0xFF778096);
  static const success = Color(0xFF35B88F);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, surface: background),
    fontFamily: 'Roboto',
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: textPrimary,
        fontWeight: FontWeight.w800,
      ),
      titleLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(color: textSecondary),
    ),
  );
}
