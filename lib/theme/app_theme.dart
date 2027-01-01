import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0D9488);
  static const Color onPrimary = Color(0xFF042F2E);
  static const Color secondary = Color(0xFF14B8A6);
  static const Color accent = Color(0xFFEA580C);
  static const Color background = Color(0xFFF0FDFA);
  static const Color foreground = Color(0xFF134E4A);
  static const Color card = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFFE8F1F4);
  static const Color mutedForeground = Color(0xFF334155);
  static const Color border = Color(0xFF0F766E);
  static const Color destructive = Color(0xFFB91C1C);
  static const Color onDestructive = Color(0xFFFFFFFF);

  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkCard = Color(0xFF134E4A);
  static const Color darkForeground = Color(0xFFF0FDFA);
  static const Color darkMuted = Color(0xFF1E293B);
  static const Color darkMutedForeground = Color(0xFFE2E8F0);
  static const Color darkBorder = Color(0xFF5EEAD4);
  static const Color darkPrimary = Color(0xFF2DD4BF);
}

class AppTheme {
  static ThemeData light() {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Color(0xFFFFFFFF),
      secondary: AppColors.secondary,
      onSecondary: AppColors.foreground,
      error: AppColors.destructive,
      onError: AppColors.onDestructive,
      surface: AppColors.card,
      onSurface: AppColors.foreground,
      outline: AppColors.border,
    );
    return _base(scheme, AppColors.background, AppColors.border);
  }

  static ThemeData dark() {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.darkForeground,
      error: Color(0xFFFCA5A5),
      onError: Color(0xFF450A0A),
      surface: AppColors.darkCard,
      onSurface: AppColors.darkForeground,
      outline: AppColors.darkBorder,
    );
    return _base(scheme, AppColors.darkBackground, AppColors.darkBorder);
  }

  static ThemeData _base(ColorScheme scheme, Color scaffold, Color border) {
    final radius = BorderRadius.circular(8);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.brightness == Brightness.light
            ? AppColors.foreground
            : AppColors.darkBackground,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          return TextStyle(
            fontSize: 13,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: radius),
      ),
      focusColor: scheme.primary.withValues(alpha: 0.18),
    );
  }
}
