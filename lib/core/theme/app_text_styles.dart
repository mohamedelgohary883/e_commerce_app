import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:flutter/painting.dart';

/// Shopora design-system typography tokens, resolved from the active palette.
abstract final class AppTextStyles {
  static const String fontFamilyBody = 'DM Sans';
  static const String fontFamilyDisplay = 'Playfair Display';

  /// Welcome H1: Playfair Display 39/500, height 1.0, tracking -1.56.
  static TextStyle get welcomeHeading => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 39,
    height: 1.0,
    letterSpacing: -1.56,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  /// Screen/auth H1: Playfair Display 34/500, height 1.25, tracking -1.36.
  static TextStyle get screenHeading => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 34,
    height: 1.25,
    letterSpacing: -1.36,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  /// Brand wordmark: Playfair Display 30/600, height 1.0, tracking -1.65.
  static TextStyle get brandWordmark => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 30,
    height: 1.0,
    letterSpacing: -1.65,
    fontWeight: FontWeight.w600,
    color: AppColors.brandWordmark,
  );

  /// Product detail name: Playfair Display 30.
  static TextStyle get productDetailName => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 30,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  /// Eyebrow caps: DM Sans 14/600, tracking 1.68, gold.
  static TextStyle get eyebrow => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    letterSpacing: 1.68,
    fontWeight: FontWeight.w600,
    color: AppColors.gold,
  );

  /// Base body text: DM Sans 14/400, height 1.5, ink.
  static TextStyle get body => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
  );

  /// Secondary body text: DM Sans 14/500, height 1.5, muted.
  static TextStyle get secondary => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );

  /// Muted paragraph text: DM Sans 14/400, height 1.625, muted.
  static TextStyle get muted => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.625,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );

  /// Buttons: DM Sans 14/600, on-accent white.
  static TextStyle get button => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.onAccent,
  );

  /// Product card price: DM Sans 14/600, pine.
  static TextStyle get price => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.pine,
  );

  /// Product name: DM Sans 14/600, height 1.375, tracking -0.42, ink.
  static TextStyle get productName => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.375,
    letterSpacing: -0.42,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Labels: DM Sans 14/600, ink.
  static TextStyle get label => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Inactive bottom-nav label: DM Sans 14/500, muted.
  static TextStyle get navInactive => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );

  /// Active bottom-nav label: DM Sans 14/700, pine.
  static TextStyle get navActive => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w700,
    color: AppColors.pine,
  );

  /// Badge: DM Sans 12/700, on-pine cream, on an emerald pill.
  static TextStyle get badge => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.onPine,
  );

  /// Tag pill: DM Sans 12/700 with wide tracking (0.12em).
  static TextStyle get tag => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    letterSpacing: 1.44,
    fontWeight: FontWeight.w700,
  );

  // Home.
  static TextStyle get bannerEyebrow => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 11,
    height: 1.4,
    letterSpacing: 0.05,
    fontWeight: FontWeight.w600,
    color: AppColors.bannerAccent,
  );
  static TextStyle get bannerTitle => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 26,
    height: 1.23,
    fontWeight: FontWeight.w500,
    color: AppColors.bannerText,
  );
  static TextStyle get bannerLink => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 13,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.bannerText,
  );
  static TextStyle get sectionHeading => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 24,
    height: 1.3,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );
  static TextStyle get sectionCount => TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 13,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );
  static TextStyle get homeGreeting => TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 34,
    height: 1.25,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );
}
