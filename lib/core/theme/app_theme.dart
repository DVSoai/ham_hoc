import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const smallRadius = 12.0;
  static const mediumRadius = 16.0;
  static const largeRadius = 24.0;

  static const learningBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.background, AppColors.background, AppColors.indigoSoft],
    stops: [0, .89, 1],
  );

  static final ThemeData light = _buildLight();

  static ThemeData _buildLight() {
    final colorScheme = ColorScheme.fromSeed(seedColor: AppColors.indigo)
        .copyWith(
          primary: AppColors.indigo,
          onPrimary: AppColors.white,
          primaryContainer: AppColors.indigoSoft,
          onPrimaryContainer: AppColors.indigoDark,
          error: AppColors.error,
          surface: AppColors.background,
          onSurface: AppColors.text,
          onSurfaceVariant: AppColors.textSecondary,
          outlineVariant: AppColors.locked,
        );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      fontFamily: 'Noto Sans',
      fontFamilyFallback: const ['Noto Sans KR', 'Noto Sans SC'],
      navigationBarTheme: NavigationBarThemeData(
        height: 76,
        indicatorColor: colorScheme.primaryContainer,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(mediumRadius),
          ),
        ),
      ),
    );
  }
}
