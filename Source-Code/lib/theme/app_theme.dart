import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const purple = Color(0xFF7B61E8);
  static const purpleDeep = Color(0xFF5E46C9);
  static const pink = Color(0xFFF28DB2);
  static const pinkSoft = Color(0xFFFCE9F1);
  static const blue = Color(0xFF8FD3F4);
  static const blueSoft = Color(0xFFEAF7FD);
  static const lavender = Color(0xFFF1EEFC);
  static const canvas = Color(0xFFFCFAFF);
  static const ink = Color(0xFF2E2545);
  static const muted = Color(0xFF746D86);
  static const line = Color(0xFFE9E3F5);
}

abstract final class AppTheme {
  static const seed = AppColors.purple;

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.purple,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFEAE4FF),
      onPrimaryContainer: AppColors.purpleDeep,
      secondary: AppColors.pink,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.pinkSoft,
      onSecondaryContainer: const Color(0xFF8D3E63),
      tertiary: const Color(0xFF4FA8D8),
      onTertiary: Colors.white,
      tertiaryContainer: AppColors.blueSoft,
      onTertiaryContainer: const Color(0xFF1F5F82),
      surface: Colors.white,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.muted,
      outlineVariant: AppColors.line,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.canvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: AppColors.ink,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          side: BorderSide(color: AppColors.line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 74,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEAE4FF),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.purple : AppColors.muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.purple : AppColors.muted,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.purple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: AppColors.muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.purple, width: 1.4),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFC9BEFF),
      secondary: const Color(0xFFF6B6CE),
      tertiary: const Color(0xFFA9DBF8),
      surface: const Color(0xFF1B1826),
      onSurface: const Color(0xFFF4F1FA),
      onSurfaceVariant: const Color(0xFFC9C2D8),
      outlineVariant: const Color(0xFF3A344D),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF14121C),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
        ),
      ),
    );
  }
}
