import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

abstract final class AppTheme {
  static const Color _seedColor = Color(0xFF2563EB);

  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      cardTheme: const CardThemeData(
        elevation: 1,
        margin: AppDimensions.cardMargin,
        shape: RoundedRectangleBorder(
          borderRadius: AppDimensions.cardBorderRadius,
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: AppDimensions.cardBorderRadius,
        ),
        contentPadding: AppDimensions.inputContentPadding,
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppDimensions.spacing16,
          vertical: AppDimensions.spacing4,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(44),
          shape: const RoundedRectangleBorder(
            borderRadius: AppDimensions.cardBorderRadius,
          ),
          textStyle: const TextStyle(letterSpacing: 0),
        ),
      ),
    );
  }
}
