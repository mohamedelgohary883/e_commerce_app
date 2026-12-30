import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Material [TextTheme] mapped from the Shopora text-style tokens.
TextTheme buildShoporaTextTheme() => TextTheme(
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
