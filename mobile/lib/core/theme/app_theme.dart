import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  // Brand & Semantic
  static const brandGreen = Color(0xFF1B8A5A);
  static const warning = Color(0xFFF59E0B);
  static const alertRed = Color(0xFFDC2626);

  // Light tokens from Stitch tailwind.config
  static const lightPrimary = Color(0xFF006A42);
  static const lightOnPrimary = Color(0xFFFFFFFF);
  static const lightPrimaryContainer = Color(0xFF128556);
  static const lightOnPrimaryContainer = Color(0xFFF6FFF6);
  static const lightSecondary = Color(0xFF426650);
  static const lightOnSecondary = Color(0xFFFFFFFF);
  static const lightSecondaryContainer = Color(0xFFC1E9CE);
  static const lightOnSecondaryContainer = Color(0xFF173A26);
  static const lightTertiary = Color(0xFF983F44);
  static const lightOnTertiary = Color(0xFFFFFFFF);
  static const lightError = Color(0xFFDC2626);
  static const lightOnError = Color(0xFFFFFFFF);
  static const lightErrorContainer = Color(0xFFFFDAD6);
  static const lightOnErrorContainer = Color(0xFF93000A);
  static const lightBackground = Color(0xFFF6FBF4);
  static const lightSurface = Color(0xFFF6FBF4);
  static const lightSurfaceLowest = Color(0xFFFFFFFF);
  static const lightSurfaceLow = Color(0xFFF0F5EE);
  static const lightSurfaceContainer = Color(0xFFEAEFE9);
  static const lightOnSurface = Color(0xFF171D19);
  static const lightOnSurfaceVariant = Color(0xFF3E4941);
  static const lightOutline = Color(0xFF566159);
  static const lightOutlineVariant = Color(0xFFBDCABF);

  // Dark tokens from Stitch tailwind.config
  static const darkPrimary = Color(0xFF76DAA3);
  static const darkOnPrimary = Color(0xFF003921);
  static const darkPrimaryContainer = Color(0xFF3CA270);
  static const darkOnPrimaryContainer = Color(0xFF000E05);
  static const darkSecondary = Color(0xFFA8D0B5);
  static const darkOnSecondary = Color(0xFF133724);
  static const darkSecondaryContainer = Color(0xFF2A4E3A);
  static const darkOnSecondaryContainer = Color(0xFF97BEA4);
  static const darkTertiary = Color(0xFFFFB3B3);
  static const darkOnTertiary = Color(0xFF5F131C);
  static const darkError = Color(0xFFFFB4AB);
  static const darkOnError = Color(0xFF690005);
  static const darkErrorContainer = Color(0xFF93000A);
  static const darkOnErrorContainer = Color(0xFFFFDAD6);
  static const darkBackground = Color(0xFF0F1511);
  static const darkSurface = Color(0xFF0F1511);
  static const darkSurfaceLowest = Color(0xFF0A0F0C);
  static const darkSurfaceLow = Color(0xFF171D19);
  static const darkSurfaceContainer = Color(0xFF1B211D);
  static const darkOnSurface = Color(0xFFDFE4DD);
  static const darkOnSurfaceVariant = Color(0xFFBDCABF);
  static const darkOutline = Color(0xFF88948A);
  static const darkOutlineVariant = Color(0xFF3E4941);

  // Status Chips
  static const statusPendingBg = Color(0xFFEAEFE9);
  static const statusPendingText = Color(0xFF3E4941);
  static const statusAcceptedBg = Color(0xFFDBEAFE);
  static const statusAcceptedText = Color(0xFF1E40AF);
  static const statusPreparingBg = Color(0xFFFEF3C7);
  static const statusPreparingText = Color(0xFF92400E);
  static const statusReadyBg = Color(0xFFD1FAE5);
  static const statusReadyText = Color(0xFF065F46);
  static const statusCompletedBg = Color(0xFF065F46);
  static const statusCompletedText = Color(0xFFFFFFFF);
  static const statusCancelledBg = Color(0xFFFEE2E2);
  static const statusCancelledText = Color(0xFF991B1B);
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightOnPrimary,
      primaryContainer: AppColors.lightPrimaryContainer,
      onPrimaryContainer: AppColors.lightOnPrimaryContainer,
      secondary: AppColors.lightSecondary,
      onSecondary: AppColors.lightOnSecondary,
      secondaryContainer: AppColors.lightSecondaryContainer,
      onSecondaryContainer: AppColors.lightOnSecondaryContainer,
      tertiary: AppColors.lightTertiary,
      onTertiary: AppColors.lightOnTertiary,
      error: AppColors.lightError,
      onError: AppColors.lightOnError,
      errorContainer: AppColors.lightErrorContainer,
      onErrorContainer: AppColors.lightOnErrorContainer,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
      onSurfaceVariant: AppColors.lightOnSurfaceVariant,
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutlineVariant,
      surfaceContainerLowest: AppColors.lightSurfaceLowest,
      surfaceContainerLow: AppColors.lightSurfaceLow,
      surfaceContainer: AppColors.lightSurfaceContainer,
    );

    return _buildTheme(scheme);
  }

  static ThemeData dark() {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,
      primaryContainer: AppColors.darkPrimaryContainer,
      onPrimaryContainer: AppColors.darkOnPrimaryContainer,
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkOnSecondary,
      secondaryContainer: AppColors.darkSecondaryContainer,
      onSecondaryContainer: AppColors.darkOnSecondaryContainer,
      tertiary: AppColors.darkTertiary,
      onTertiary: AppColors.darkOnTertiary,
      error: AppColors.darkError,
      onError: AppColors.darkOnError,
      errorContainer: AppColors.darkErrorContainer,
      onErrorContainer: AppColors.darkOnErrorContainer,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
      onSurfaceVariant: AppColors.darkOnSurfaceVariant,
      outline: AppColors.darkOutline,
      outlineVariant: AppColors.darkOutlineVariant,
      surfaceContainerLowest: AppColors.darkSurfaceLowest,
      surfaceContainerLow: AppColors.darkSurfaceLow,
      surfaceContainer: AppColors.darkSurfaceContainer,
    );

    return _buildTheme(scheme);
  }

  static ThemeData _buildTheme(ColorScheme scheme) {
    final baseText = GoogleFonts.interTextTheme().apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: baseText,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surfaceContainerLowest,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(color: scheme.outlineVariant),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    );
  }
}
