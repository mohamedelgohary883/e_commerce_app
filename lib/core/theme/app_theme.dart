import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/theme/app_text_theme.dart';
import 'package:flutter/material.dart';

/// Shopora design-system [ThemeData] assembled from a token palette.
abstract final class AppTheme {
  static ThemeData get light => build(ShoporaPalette.light);
  static ThemeData get dark => build(ShoporaPalette.dark);

  static ThemeData build(ShoporaPalette palette) {
    AppColors.activate(palette);
    final ColorScheme colorScheme = ColorScheme(
      brightness: palette.brightness,
      primary: palette.emerald,
      onPrimary: palette.onAccent,
      primaryContainer: palette.mint,
      onPrimaryContainer: palette.pine,
      secondary: palette.pineSurface,
      onSecondary: palette.onPine,
      secondaryContainer: palette.mint,
      onSecondaryContainer: palette.pine,
      tertiary: palette.gold,
      onTertiary: palette.onAccent,
      error: palette.error,
      onError: palette.brightness == Brightness.dark
          ? const Color(0xFF690005)
          : palette.onAccent,
      surface: palette.ivory,
      onSurface: palette.ink,
      onSurfaceVariant: palette.muted,
      outline: palette.line,
      outlineVariant: palette.line,
      shadow: Colors.transparent,
      surfaceTint: Colors.transparent,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: palette.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.ivory,
      shadowColor: Colors.transparent,
      fontFamily: AppTextStyles.fontFamilyBody,
      textTheme: buildShoporaTextTheme(),
      cardTheme: _cardTheme(palette),
      inputDecorationTheme: _inputDecorationTheme(palette),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _primaryButtonStyle(palette),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: _primaryButtonStyle(palette),
      ),
      bottomNavigationBarTheme: _bottomNavigationBarTheme(palette),
      navigationBarTheme: _navigationBarTheme(palette),
    );
  }

  static CardThemeData _cardTheme(ShoporaPalette p) => CardThemeData(
    color: p.card,
    elevation: 0,
    shadowColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: const BorderRadius.all(Radius.circular(AppRadii.card)),
      side: BorderSide(color: p.line, width: AppSizes.borderWidth),
    ),
  );

  static OutlineInputBorder _inputBorder(ShoporaPalette p) => OutlineInputBorder(
    borderRadius: const BorderRadius.all(Radius.circular(AppRadii.input)),
    borderSide: BorderSide(color: p.line, width: AppSizes.borderWidth),
  );

  static InputDecorationThemeData _inputDecorationTheme(ShoporaPalette p) {
    return InputDecorationThemeData(
      filled: true,
      fillColor: p.card,
      constraints: const BoxConstraints(minHeight: AppSizes.inputMinHeight),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.inputHorizontalPadding,
        vertical: 12,
      ),
      border: _inputBorder(p),
      enabledBorder: _inputBorder(p),
      disabledBorder: _inputBorder(p),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.input)),
        borderSide: BorderSide(color: p.emerald, width: AppSizes.borderWidth),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.input)),
        borderSide: BorderSide(color: p.error, width: AppSizes.borderWidth),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.input)),
        borderSide: BorderSide(color: p.error, width: AppSizes.borderWidth),
      ),
      hintStyle: AppTextStyles.muted,
      labelStyle: AppTextStyles.muted,
      floatingLabelStyle: AppTextStyles.muted,
      errorStyle: AppTextStyles.muted.copyWith(color: p.error),
      iconColor: p.muted,
      prefixIconColor: p.muted,
      suffixIconColor: p.muted,
    );
  }

  static ButtonStyle _primaryButtonStyle(ShoporaPalette p) {
    return ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(0, AppSizes.buttonMinHeight),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      elevation: const WidgetStatePropertyAll(0),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) return p.line;
        if (states.contains(WidgetState.pressed) ||
            states.contains(WidgetState.hovered)) {
          return p.emeraldPressed;
        }
        return p.emerald;
      }),
      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        return states.contains(WidgetState.disabled) ? p.muted : p.onAccent;
      }),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.button)),
        ),
      ),
      textStyle: WidgetStatePropertyAll(AppTextStyles.button),
    );
  }

  static BottomNavigationBarThemeData _bottomNavigationBarTheme(
    ShoporaPalette p,
  ) {
    return BottomNavigationBarThemeData(
      backgroundColor: p.bottomNavSurface,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: p.pine,
      unselectedItemColor: p.muted,
      selectedLabelStyle: AppTextStyles.navActive,
      unselectedLabelStyle: AppTextStyles.navInactive,
      selectedIconTheme: IconThemeData(color: p.pine),
      unselectedIconTheme: IconThemeData(color: p.muted),
    );
  }

  static NavigationBarThemeData _navigationBarTheme(ShoporaPalette p) {
    return NavigationBarThemeData(
      height: AppSizes.bottomNavItemMinHeight,
      backgroundColor: p.bottomNavSurface,
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      indicatorColor: p.mint,
      indicatorShape: const StadiumBorder(),
      labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
        return states.contains(WidgetState.selected)
            ? AppTextStyles.navActive
            : AppTextStyles.navInactive;
      }),
      iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
        final Color color = states.contains(WidgetState.selected)
            ? p.pine
            : p.muted;
        return IconThemeData(color: color);
      }),
    );
  }
}
