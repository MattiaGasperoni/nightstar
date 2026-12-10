import 'package:flutter/material.dart';

/// I colori dell'app, in un posto solo.
class AppColors {
  static const background = Color(0xFF09070F);
  static const surface = Color(0xFF13101C);
  static const outline = Color(0xFF2E2842);

  static const textPrimary = Color(0xFFF5F2FF);
  static const textMuted = Color(0xFFA39BBE);

  static const magenta = Color(0xFFFF2D95);
  static const violet = Color(0xFF8B5CF6);
  static const cyan = Color(0xFF22D3EE);
}

/// Il tema scuro dell'app, in stile nightlife.
class AppTheme {
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.magenta,
      secondary: AppColors.cyan,
      tertiary: AppColors.violet,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textMuted,
      outline: AppColors.outline,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.magenta.withValues(alpha: 0.18),
    ),
  );
}