import 'package:flutter/material.dart';

import '../models/event.dart';

/// I colori dell'app, in un posto solo.
class AppColors {
  // Sfondi scuri basati su #1E1E24
  static const background = Color(0xFF141418); // Versione più profonda per lo sfondo principale
  static const surface = Color(0xFF1E1E24);    // Colore scuro della palette per card e barre[cite: 1]
  static const outline = Color(0xFF34343E);    // Bordo sottile in tono

  // Testi caldi basati su #F4F1EA[cite: 1]
  static const textPrimary = Color(0xFFF4F1EA); // Bianco caldo della palette[cite: 1]
  static const textMuted = Color(0xFFB5B0A6);   // Versione attenuata del bianco caldo

  // Accenti arancioni/ambra della palette[cite: 1]
  static const vermilion = Color(0xFFE34A2B);   // Rosso-arancio intenso[cite: 1]
  static const orange = Color(0xFFFF7A1A);      // Arancione vibrante (primario)[cite: 1]
  static const amber = Color(0xFFFFC857);       // Giallo-ambra caldo[cite: 1]
}

/// The theme of the app, including colors, typography, and other visual properties.
class AppTheme 
{
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.orange,
      onPrimary: AppColors.background, // Testo scuro sui pulsanti arancioni per massimo contrasto
      secondary: AppColors.amber,
      tertiary: AppColors.vermilion,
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
      indicatorColor: AppColors.orange.withValues(alpha: 0.18),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.orange.withValues(alpha: 0.25),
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
class AppGradients 
{
  static LinearGradient forVenue(VenueType type) 
  {
    final colors = switch (type) {
      VenueType.club => [AppColors.vermilion, AppColors.orange],
      VenueType.pub => [AppColors.orange, AppColors.amber],
      VenueType.cocktailBar => [AppColors.vermilion, AppColors.amber],
    };

    return LinearGradient(
      colors: colors,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}