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
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          height: 1.18,
        ),
        titleLarge: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          height: 1.22,
        ),
        titleMedium: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ),
        bodyMedium: TextStyle(fontSize: 15, height: 1.32),
        labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 70,
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.indigoSoft,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.indigo
                : AppColors.textSecondary,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            color: states.contains(WidgetState.selected)
                ? AppColors.indigo
                : AppColors.textSecondary,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
    );
  }
}
