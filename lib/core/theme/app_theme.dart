import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Shopora design-system [ThemeData] assembled from the approved tokens.
abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: _colorScheme,
    scaffoldBackgroundColor: AppColors.ivory,
    shadowColor: Colors.transparent,
    fontFamily: AppTextStyles.fontFamilyBody,
    textTheme: _textTheme,
    cardTheme: _cardTheme,
    inputDecorationTheme: _inputDecorationTheme,
    elevatedButtonTheme: ElevatedButtonThemeData(style: _primaryButtonStyle),
    filledButtonTheme: FilledButtonThemeData(style: _primaryButtonStyle),
    bottomNavigationBarTheme: _bottomNavigationBarTheme,
    navigationBarTheme: _navigationBarTheme,
  );

  static const ColorScheme _colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.emerald,
    onPrimary: AppColors.card,
    primaryContainer: AppColors.mint,
    onPrimaryContainer: AppColors.pine,
    secondary: AppColors.pine,
    onSecondary: AppColors.card,
    secondaryContainer: AppColors.mint,
    onSecondaryContainer: AppColors.pine,
    tertiary: AppColors.gold,
    onTertiary: AppColors.card,
    error: AppColors.error,
    onError: AppColors.card,
    surface: AppColors.ivory,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.muted,
    outline: AppColors.line,
    outlineVariant: AppColors.line,
    shadow: Colors.transparent,
    surfaceTint: Colors.transparent,
  );

  static const TextTheme _textTheme = TextTheme(
    displayLarge: AppTextStyles.welcomeHeading,
    displayMedium: AppTextStyles.screenHeading,
    displaySmall: AppTextStyles.productDetailName,
    headlineLarge: AppTextStyles.welcomeHeading,
    headlineMedium: AppTextStyles.screenHeading,
    headlineSmall: AppTextStyles.brandWordmark,
    titleLarge: AppTextStyles.label,
    titleMedium: AppTextStyles.label,
    titleSmall: AppTextStyles.label,
    bodyLarge: AppTextStyles.body,
    bodyMedium: AppTextStyles.body,
    bodySmall: AppTextStyles.muted,
    labelLarge: AppTextStyles.label,
    labelMedium: AppTextStyles.label,
    labelSmall: AppTextStyles.eyebrow,
  );

  static const CardThemeData _cardTheme = CardThemeData(
    color: AppColors.card,
    elevation: 0,
    shadowColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadii.card)),
      side: BorderSide(color: AppColors.line, width: AppSizes.borderWidth),
    ),
  );

  static const OutlineInputBorder _inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppRadii.input)),
    borderSide: BorderSide(color: AppColors.line, width: AppSizes.borderWidth),
  );

  static const OutlineInputBorder _focusedInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppRadii.input)),
    borderSide: BorderSide(
      color: AppColors.emerald,
      width: AppSizes.borderWidth,
    ),
  );

  static const OutlineInputBorder _errorInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppRadii.input)),
    borderSide: BorderSide(color: AppColors.error, width: AppSizes.borderWidth),
  );

  static final InputDecorationThemeData _inputDecorationTheme =
      InputDecorationThemeData(
        filled: true,
        fillColor: AppColors.card,
        constraints: const BoxConstraints(minHeight: AppSizes.inputMinHeight),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.inputHorizontalPadding,
          vertical: 12,
        ),
        border: _inputBorder,
        enabledBorder: _inputBorder,
        disabledBorder: _inputBorder,
        focusedBorder: _focusedInputBorder,
        errorBorder: _errorInputBorder,
        focusedErrorBorder: _errorInputBorder,
        hintStyle: AppTextStyles.muted,
        labelStyle: AppTextStyles.muted,
        floatingLabelStyle: AppTextStyles.muted,
        errorStyle: AppTextStyles.muted.copyWith(color: AppColors.error),
        iconColor: AppColors.muted,
        prefixIconColor: AppColors.muted,
        suffixIconColor: AppColors.muted,
      );

  static final ButtonStyle _primaryButtonStyle = ButtonStyle(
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
      if (states.contains(WidgetState.disabled)) {
        return AppColors.line;
      }
      if (states.contains(WidgetState.pressed) ||
          states.contains(WidgetState.hovered)) {
        return AppColors.pine;
      }
      return AppColors.emerald;
    }),
    foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
      return states.contains(WidgetState.disabled)
          ? AppColors.muted
          : AppColors.card;
    }),
    shape: const WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppRadii.button)),
      ),
    ),
    textStyle: const WidgetStatePropertyAll(AppTextStyles.button),
  );

  static const BottomNavigationBarThemeData _bottomNavigationBarTheme =
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.bottomNavSurface,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.pine,
        unselectedItemColor: AppColors.muted,
        selectedLabelStyle: AppTextStyles.navActive,
        unselectedLabelStyle: AppTextStyles.navInactive,
        selectedIconTheme: IconThemeData(color: AppColors.pine),
        unselectedIconTheme: IconThemeData(color: AppColors.muted),
      );

  static final NavigationBarThemeData _navigationBarTheme =
      NavigationBarThemeData(
        height: AppSizes.bottomNavItemMinHeight,
        backgroundColor: AppColors.bottomNavSurface,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.mint,
        indicatorShape: const StadiumBorder(),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          return states.contains(WidgetState.selected)
              ? AppTextStyles.navActive
              : AppTextStyles.navInactive;
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          final Color color = states.contains(WidgetState.selected)
              ? AppColors.pine
              : AppColors.muted;
          return IconThemeData(color: color);
        }),
      );
}
