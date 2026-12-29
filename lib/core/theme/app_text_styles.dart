import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:flutter/painting.dart';

/// Shopora design-system typography tokens.
abstract final class AppTextStyles {
  static const String fontFamilyBody = 'DM Sans';
  static const String fontFamilyDisplay = 'Playfair Display';

  /// Welcome H1: Playfair Display 39/500, height 1.0, tracking -1.56.
  static const TextStyle welcomeHeading = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 39,
    height: 1.0,
    letterSpacing: -1.56,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  /// Screen/auth H1: Playfair Display 34/500, height 1.25, tracking -1.36.
  static const TextStyle screenHeading = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 34,
    height: 1.25,
    letterSpacing: -1.36,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  /// Brand wordmark: Playfair Display 30/600, height 1.0, tracking -1.65.
  static const TextStyle brandWordmark = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 30,
    height: 1.0,
    letterSpacing: -1.65,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Product detail name: Playfair Display 30.
  static const TextStyle productDetailName = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 30,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  /// Eyebrow caps: DM Sans 14/600, tracking 1.68, gold.
  static const TextStyle eyebrow = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    letterSpacing: 1.68,
    fontWeight: FontWeight.w600,
    color: AppColors.gold,
  );

  /// Base body text: DM Sans 14/400, height 1.5, ink.
  static const TextStyle body = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
  );

  /// Secondary body text: DM Sans 14/500, height 1.5, muted.
  static const TextStyle secondary = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );

  /// Muted paragraph text: DM Sans 14/400, height 1.625, muted.
  static const TextStyle muted = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.625,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );

  /// Buttons: DM Sans 14/600, white.
  static const TextStyle button = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.card,
  );

  /// Product card price: DM Sans 14/600, pine.
  static const TextStyle price = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.pine,
  );

  /// Product name: DM Sans 14/600, height 1.375, tracking -0.42, ink.
  static const TextStyle productName = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.375,
    letterSpacing: -0.42,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Labels: DM Sans 14/600, ink.
  static const TextStyle label = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Inactive bottom-nav label: DM Sans 14/500, muted.
  static const TextStyle navInactive = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );

  /// Active bottom-nav label: DM Sans 14/700, pine.
  static const TextStyle navActive = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 14,
    height: 1.5,
    fontWeight: FontWeight.w700,
    color: AppColors.pine,
  );

  /// Badge: DM Sans 12/700, white, on an emerald pill.
  static const TextStyle badge = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.card,
  );

  /// Tag pill: DM Sans 12/700 with wide tracking (0.12em).
  static const TextStyle tag = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 12,
    letterSpacing: 1.44,
    fontWeight: FontWeight.w700,
  );

  // Home.
  static const TextStyle bannerEyebrow = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 11,
    height: 1.4,
    letterSpacing: 0.05,
    fontWeight: FontWeight.w600,
    color: AppColors.bannerAccent,
  );
  static const TextStyle bannerTitle = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 26,
    height: 1.23,
    fontWeight: FontWeight.w500,
    color: AppColors.bannerText,
  );
  static const TextStyle bannerLink = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 13,
    height: 1.5,
    fontWeight: FontWeight.w600,
    color: AppColors.bannerText,
  );
  static const TextStyle sectionHeading = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 24,
    height: 1.3,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );
  static const TextStyle sectionCount = TextStyle(
    fontFamily: fontFamilyBody,
    fontSize: 13,
    height: 1.5,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );
  static const TextStyle homeGreeting = TextStyle(
    fontFamily: fontFamilyDisplay,
    fontSize: 34,
    height: 1.25,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );
}
