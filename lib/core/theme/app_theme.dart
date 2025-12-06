// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Define a set of consistent design constants
  static const double _cardBorderRadius = 8.0;
  static const double _buttonBorderRadius = 8.0;
  static const double _inputBorderRadius = 8.0;
  static const double _appBarElevation = 0.0;
  static const double _cardElevation = 1.0;
  static const double _buttonElevation = 1.0;
  static const double _horizontalPadding = 16.0;
  static const double _verticalPadding = 12.0;
  static const double _buttonHeight = 48.0;
  static const double _buttonTextFontSize = 16.0;

  // Light Theme Colors
  static const Color _lightPrimaryColor = Color(0xFFB0BEC5); // Blue Grey 200
  static const Color _lightSecondaryColor = Color(0xFF90A4AE); // Blue Grey 300
  static const Color _lightSurfaceColor = Color(0xFFFFFFFF); // White
  // static const Color _lightSurfaceColor = Color(0xFFF5F5F5); // Grey 100
  static const Color _lightErrorColor = Color(0xFFB00020); // Standard Red for errors
  static const Color _lightOnPrimaryColor = Color(0xFF212121); // Grey 900
  static const Color _lightOnSecondaryColor = Color(0xFF424242); // Grey 800
  static const Color _lightOnSurfaceColor = Color(0xFF212121); // Grey 900
  // static const Color _lightOnSurfaceColor = Color(0xFF424242); // Grey 800
  static const Color _lightOnErrorColor = Color(0xFFFFFFFF); // White for text on error background

  // Dark Theme Colors
  static const Color _darkPrimaryColor = Color(0xFF424242); // Grey 800
  static const Color _darkSecondaryColor = Color(0xFF616161); // Grey 700
  static const Color _darkSurfaceColor = Color(0xFF121212); // Almost Black
  // static const Color _darkSurfaceColor = Color(0xFF1E1E1E); // Dark Grey
  static const Color _darkErrorColor = Color(0xFFCF6679); // Standard Red for errors (dark)
  static const Color _darkOnPrimaryColor = Color(0xFFFFFFFF); // White
  static const Color _darkOnSecondaryColor = Color(0xFFBDBDBD); // Grey 400
  static const Color _darkOnSurfaceColor = Color(0xFFE0E0E0); // Grey 200
  // static const Color _darkOnSurfaceColor = Color(0xFFBDBDBD); // Grey 400
  static const Color _darkOnErrorColor = Color(0xFF121212); // Almost Black for text on error background

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    // Use ColorScheme for centralizing color definitions
    colorScheme: const ColorScheme(
      primary: _lightPrimaryColor,
      onPrimary: _lightOnPrimaryColor,
      secondary: _lightSecondaryColor,
      onSecondary: _lightOnSecondaryColor,
      error: _lightErrorColor,
      onError: _lightOnErrorColor,
      surface: _lightSurfaceColor,
      onSurface: _lightOnSurfaceColor,
      // surface: _lightSurfaceColor,
      // onSurface: _lightOnSurfaceColor,
      brightness: Brightness.light,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    appBarTheme: const AppBarTheme(
      backgroundColor: _lightSurfaceColor,
      foregroundColor: _lightOnSurfaceColor,
      elevation: _appBarElevation, // Use constant
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: _lightOnSurfaceColor,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    scaffoldBackgroundColor: _lightSurfaceColor,
    cardTheme: CardThemeData(
      elevation: _cardElevation, // Use constant
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_cardBorderRadius), // Use constant
      ),
      margin: EdgeInsets.zero,
      color: _lightSurfaceColor,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 96.0, fontWeight: FontWeight.w300, color: _lightOnSurfaceColor),
      displayMedium: TextStyle(fontSize: 60.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      displaySmall: TextStyle(fontSize: 48.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      headlineLarge: TextStyle(fontSize: 34.0, fontWeight: FontWeight.w500, color: _lightOnSurfaceColor),
      headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w500, color: _lightOnSurfaceColor),
      headlineSmall: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500, color: _lightOnSurfaceColor),
      titleLarge: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w500, color: _lightOnSurfaceColor),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: _lightOnSurfaceColor),
      bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      labelLarge: TextStyle(fontSize: _buttonTextFontSize, fontWeight: FontWeight.w500, color: _lightOnPrimaryColor), // Use constant
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
      labelSmall: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w400, color: _lightOnSurfaceColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _lightSurfaceColor,
      hoverColor: _lightSecondaryColor.withValues(alpha: 0.1),
      contentPadding: const EdgeInsets.symmetric(horizontal: _horizontalPadding, vertical: _verticalPadding), // Use constants
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_inputBorderRadius), // Use constant
        borderSide: BorderSide(color: _lightOnSurfaceColor.withValues(alpha: 0.12)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_inputBorderRadius), // Use constant
        borderSide: BorderSide(color: _lightOnSurfaceColor.withValues(alpha: 0.12)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_inputBorderRadius), // Use constant
        borderSide: BorderSide(color: _lightSecondaryColor, width: 1.0),
      ),
      labelStyle: TextStyle(color: _lightOnSurfaceColor.withValues(alpha: 0.7)),
      hintStyle: TextStyle(color: _lightOnSurfaceColor.withValues(alpha: 0.5)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: _lightOnPrimaryColor,
        backgroundColor: _lightSecondaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_buttonBorderRadius)), // Use constant
        padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding, vertical: _verticalPadding), // Use constants
        textStyle: const TextStyle(fontSize: _buttonTextFontSize, fontWeight: FontWeight.w500), // Use constant
        elevation: _buttonElevation, // Use constant
        minimumSize: const Size(0, _buttonHeight), // Enforce minimum height
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _lightSecondaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_buttonBorderRadius)), // Use constant
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: _lightOnSurfaceColor,
        side: BorderSide(color: _lightOnSurfaceColor.withValues(alpha: 0.5)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_buttonBorderRadius)), // Use constant
        padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding, vertical: _verticalPadding), // Use constants
        textStyle: const TextStyle(fontSize: _buttonTextFontSize, fontWeight: FontWeight.w500), // Use constant
        minimumSize: const Size(0, _buttonHeight), // Enforce minimum height
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    // Use ColorScheme for centralizing color definitions
    colorScheme: const ColorScheme(
      primary: _darkPrimaryColor,
      onPrimary: _darkOnPrimaryColor,
      secondary: _darkSecondaryColor,
      onSecondary: _darkOnSecondaryColor,
      error: _darkErrorColor,
      onError: _darkOnErrorColor,
      surface: _darkSurfaceColor,
      onSurface: _darkOnSurfaceColor,
      // surface: _darkSurfaceColor,
      // onSurface: _darkOnSurfaceColor,
      brightness: Brightness.dark,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkSurfaceColor,
      foregroundColor: _darkOnSurfaceColor,
      elevation: _appBarElevation, // Use constant
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: _darkOnSurfaceColor,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    scaffoldBackgroundColor: _darkSurfaceColor,
    cardTheme: CardThemeData(
      elevation: _cardElevation, // Use constant
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_cardBorderRadius), // Use constant
      ),
      margin: EdgeInsets.zero, // Keeping it at zero for now, consistent with light theme
      color: _darkSurfaceColor,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 96.0, fontWeight: FontWeight.w300, color: _darkOnSurfaceColor),
      displayMedium: TextStyle(fontSize: 60.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      displaySmall: TextStyle(fontSize: 48.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      headlineLarge: TextStyle(fontSize: 34.0, fontWeight: FontWeight.w500, color: _darkOnSurfaceColor),
      headlineMedium: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w500, color: _darkOnSurfaceColor),
      headlineSmall: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500, color: _darkOnSurfaceColor),
      titleLarge: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w500, color: _darkOnSurfaceColor),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: _darkOnSurfaceColor),
      bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      labelLarge: TextStyle(fontSize: _buttonTextFontSize, fontWeight: FontWeight.w500, color: _darkOnPrimaryColor), // Use constant
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
      labelSmall: TextStyle(fontSize: 10.0, fontWeight: FontWeight.w400, color: _darkOnSurfaceColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _darkSurfaceColor,
      hoverColor: _darkSecondaryColor.withValues(alpha: 0.1),
      contentPadding: const EdgeInsets.symmetric(horizontal: _horizontalPadding, vertical: _verticalPadding), // Use constants
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_inputBorderRadius), // Use constant
        borderSide: BorderSide(color: _darkOnSurfaceColor.withValues(alpha: 0.2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_inputBorderRadius), // Use constant
        borderSide: BorderSide(color: _darkOnSurfaceColor.withValues(alpha: 0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(_inputBorderRadius), // Use constant
        borderSide: BorderSide(color: _darkSecondaryColor, width: 1.0),
      ),
      labelStyle: TextStyle(color: _darkOnSurfaceColor.withValues(alpha: 0.7)),
      hintStyle: TextStyle(color: _darkOnSurfaceColor.withValues(alpha: 0.5)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: _darkOnPrimaryColor,
        backgroundColor: _darkSecondaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_buttonBorderRadius)), // Use constant
        padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding, vertical: _verticalPadding), // Use constants
        textStyle: const TextStyle(fontSize: _buttonTextFontSize, fontWeight: FontWeight.w500), // Use constant
        elevation: _buttonElevation, // Use constant
        minimumSize: const Size(0, _buttonHeight), // Enforce minimum height
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _darkSecondaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_buttonBorderRadius)), // Use constant
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: _darkOnSurfaceColor,
        side: BorderSide(color: _darkOnSurfaceColor.withValues(alpha: 0.5)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_buttonBorderRadius)), // Use constant
        padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding, vertical: _verticalPadding), // Use constants
        textStyle: const TextStyle(fontSize: _buttonTextFontSize, fontWeight: FontWeight.w500), // Use constant
        minimumSize: const Size(0, _buttonHeight), // Enforce minimum height
      ),
    ),
  );
}
