  // lib/src/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      textTheme: const TextTheme().copyWith(
        bodyLarge: TextStyle(
    fontFamily: 'Montserrat',),
        bodyMedium: TextStyle(
    fontFamily: 'Montserrat',),
        titleLarge: TextStyle(
    fontFamily: 'Montserrat',),
        titleMedium: TextStyle(
    fontFamily: 'Montserrat',),
        labelLarge: TextStyle(
    fontFamily: 'Montserrat',),
        displayLarge: TextStyle(
    fontFamily: 'Montserrat',),
        displayMedium: TextStyle(
    fontFamily: 'Montserrat',),
        displaySmall: TextStyle(
    fontFamily: 'Montserrat',),
        headlineLarge: TextStyle(
    fontFamily: 'Montserrat',),
        headlineMedium: TextStyle(
    fontFamily: 'Montserrat',),
        headlineSmall: TextStyle(
    fontFamily: 'Montserrat',),
        titleSmall: TextStyle(
    fontFamily: 'Montserrat',),
        bodySmall: TextStyle(
    fontFamily: 'Montserrat',),
        labelSmall: TextStyle(
    fontFamily: 'Montserrat',),
      ),
      primarySwatch: Colors.pink,
    );
  }
}
