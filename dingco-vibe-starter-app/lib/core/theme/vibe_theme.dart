import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'vibe_colors.dart';
import 'vibe_text_styles.dart';

/// 바이브코딩 테마 시스템
/// 
/// 라이트/다크 모드를 지원하는 통합 테마
class VibeTheme {
  VibeTheme._();

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // Color Scheme
      colorScheme: const ColorScheme.light(
        primary: VibeColors.primary,
        primaryContainer: VibeColors.primaryLight,
        secondary: VibeColors.secondary,
        secondaryContainer: VibeColors.secondaryLight,
        tertiary: VibeColors.accent,
        tertiaryContainer: VibeColors.accentLight,
        error: VibeColors.error,
        surface: VibeColors.surface,
        onSurface: VibeColors.textPrimary,
        surfaceContainerHighest: VibeColors.surfaceVariant,
        onSurfaceVariant: VibeColors.textSecondary,
        outline: VibeColors.grey300,
        outlineVariant: VibeColors.grey200,
        shadow: VibeColors.grey600,
      ),

      // Primary Color
      primaryColor: VibeColors.primary,
      primaryColorLight: VibeColors.primaryLight,
      primaryColorDark: VibeColors.primaryDark,

      // Scaffold
      scaffoldBackgroundColor: VibeColors.background,

      // AppBar
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: VibeColors.white,
        foregroundColor: VibeColors.textPrimary,
        titleTextStyle: VibeTextStyles.titleLarge,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),

      // Bottom Navigation
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: VibeColors.white,
        selectedItemColor: VibeColors.primary,
        unselectedItemColor: VibeColors.grey500,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // Card
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: VibeColors.white,
        surfaceTintColor: Colors.transparent,
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: VibeColors.primary,
          foregroundColor: VibeColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: VibeTextStyles.buttonMedium,
        ),
      ),

      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: VibeColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: VibeTextStyles.buttonMedium,
        ),
      ),

      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: VibeColors.primary,
          side: const BorderSide(color: VibeColors.primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: VibeTextStyles.buttonMedium,
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VibeColors.grey100,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: VibeColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: VibeColors.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: VibeColors.error, width: 2),
        ),
        labelStyle: VibeTextStyles.bodyMedium,
        hintStyle: VibeTextStyles.bodyMedium.copyWith(color: VibeColors.textTertiary),
        errorStyle: VibeTextStyles.error,
      ),

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: VibeColors.grey100,
        selectedColor: VibeColors.primary,
        disabledColor: VibeColors.grey200,
        labelStyle: VibeTextStyles.labelMedium,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      // Bottom Sheet
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: VibeColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        elevation: 8,
      ),

      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: VibeColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        elevation: 8,
        titleTextStyle: VibeTextStyles.titleLarge,
        contentTextStyle: VibeTextStyles.bodyMedium,
      ),

      // Snackbar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: VibeColors.grey800,
        contentTextStyle: VibeTextStyles.bodyMedium.copyWith(color: VibeColors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: VibeColors.grey200,
        thickness: 1,
        space: 16,
      ),

      // Progress Indicator
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: VibeColors.primary,
        linearTrackColor: VibeColors.grey200,
        circularTrackColor: VibeColors.grey200,
      ),

      // Text Theme
      textTheme: const TextTheme(
        displayLarge: VibeTextStyles.displayLarge,
        displayMedium: VibeTextStyles.displayMedium,
        displaySmall: VibeTextStyles.displaySmall,
        headlineLarge: VibeTextStyles.headlineLarge,
        headlineMedium: VibeTextStyles.headlineMedium,
        headlineSmall: VibeTextStyles.headlineSmall,
        titleLarge: VibeTextStyles.titleLarge,
        titleMedium: VibeTextStyles.titleMedium,
        titleSmall: VibeTextStyles.titleSmall,
        bodyLarge: VibeTextStyles.bodyLarge,
        bodyMedium: VibeTextStyles.bodyMedium,
        bodySmall: VibeTextStyles.bodySmall,
        labelLarge: VibeTextStyles.labelLarge,
        labelMedium: VibeTextStyles.labelMedium,
        labelSmall: VibeTextStyles.labelSmall,
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // Color Scheme
      colorScheme: ColorScheme.dark(
        primary: VibeColors.primary,
        primaryContainer: VibeColors.primaryDark,
        secondary: VibeColors.secondary,
        secondaryContainer: VibeColors.secondaryDark,
        tertiary: VibeColors.accent,
        tertiaryContainer: VibeColors.accentDark,
        error: VibeColors.error,
        surface: VibeColors.darkSurface,
        onSurface: VibeColors.white,
        surfaceContainerHighest: VibeColors.darkSurfaceVariant,
        onSurfaceVariant: VibeColors.grey300,
        outline: VibeColors.grey600,
        outlineVariant: VibeColors.grey700,
        shadow: VibeColors.black.withValues(alpha: 0.4),
      ),

      // Primary Color
      primaryColor: VibeColors.primary,
      primaryColorLight: VibeColors.primaryLight,
      primaryColorDark: VibeColors.primaryDark,

      // Scaffold
      scaffoldBackgroundColor: VibeColors.darkBackground,

      // AppBar
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: VibeColors.darkSurface,
        foregroundColor: VibeColors.white,
        titleTextStyle: VibeTextStyles.titleLarge.copyWith(color: VibeColors.white),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),

      // Card
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: VibeColors.darkSurface,
        surfaceTintColor: Colors.transparent,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: VibeTextStyles.displayLarge.copyWith(color: VibeColors.white),
        displayMedium: VibeTextStyles.displayMedium.copyWith(color: VibeColors.white),
        displaySmall: VibeTextStyles.displaySmall.copyWith(color: VibeColors.white),
        headlineLarge: VibeTextStyles.headlineLarge.copyWith(color: VibeColors.white),
        headlineMedium: VibeTextStyles.headlineMedium.copyWith(color: VibeColors.white),
        headlineSmall: VibeTextStyles.headlineSmall.copyWith(color: VibeColors.white),
        titleLarge: VibeTextStyles.titleLarge.copyWith(color: VibeColors.white),
        titleMedium: VibeTextStyles.titleMedium.copyWith(color: VibeColors.white),
        titleSmall: VibeTextStyles.titleSmall.copyWith(color: VibeColors.white),
        bodyLarge: VibeTextStyles.bodyLarge.copyWith(color: VibeColors.white),
        bodyMedium: VibeTextStyles.bodyMedium.copyWith(color: VibeColors.white),
        bodySmall: VibeTextStyles.bodySmall.copyWith(color: VibeColors.grey300),
        labelLarge: VibeTextStyles.labelLarge.copyWith(color: VibeColors.white),
        labelMedium: VibeTextStyles.labelMedium.copyWith(color: VibeColors.white),
        labelSmall: VibeTextStyles.labelSmall.copyWith(color: VibeColors.grey300),
      ),
    );
  }
}