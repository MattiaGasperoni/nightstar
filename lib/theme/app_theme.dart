import 'package:flutter/material.dart';

import '../models/event.dart';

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
      onPrimary: Colors.white,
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
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.outline,
      space: 1,
      thickness: 1,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.magenta.withValues(alpha: 0.18),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.magenta.withValues(alpha: 0.25),
      side: const BorderSide(color: AppColors.outline),
      labelStyle: const TextStyle(color: AppColors.textPrimary),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      showDragHandle: true,
    ),
  );
}

/// I gradienti degli eventi: ogni tipo di locale ha il suo.
class AppGradients {
  static LinearGradient forVenue(VenueType type) {
    final colors = switch (type) {
      VenueType.club => [const Color(0xFF7C3AED), const Color(0xFFE11D83)],
      VenueType.pub => [const Color(0xFF0E7490), const Color(0xFFDB2777)],
      VenueType.cocktailBar => [
        const Color(0xFF4338CA),
        const Color(0xFF06B6D4),
      ],
    };

    return LinearGradient(
      colors: colors,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}