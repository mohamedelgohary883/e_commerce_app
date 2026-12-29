import 'package:flutter/material.dart';

/// Shopora design-system color tokens.
abstract final class AppColors {
  // Core surfaces.
  static const Color ivory = Color(0xFFF8F6F1);
  static const Color card = Color(0xFFFFFFFF);
  static const Color bottomNavSurface = Color(0xFFFCFBF8);

  // Text.
  static const Color ink = Color(0xFF17201D);
  static const Color muted = Color(0xFF575F57);

  // Brand and actions.
  static const Color emerald = Color(0xFF0F766E);
  static const Color pine = Color(0xFF17483E);
  static const Color mint = Color(0xFFE1EDE6);
  static const Color gold = Color(0xFF845B2E);

  // Lines and imagery.
  static const Color line = Color(0xFFE1DDD2);
  static const Color imagePlaceholder = Color(0xFFDFD3C1);
  static const Color brandIconGlyph = Color(0xFFF7E9CF);

  // Promo banner.
  static const Color bannerBackground = Color(0xFF332A1B);
  static const Color bannerText = Color(0xFFFFF8EB);
  static const Color bannerMuted = Color(0xFFF0D4A8);
  static const Color bannerAccent = Color(0xFFE2C392);

  // Toast.
  static const Color toastBackground = Color.fromRGBO(0x21, 0x1B, 0x12, 0.95);
  static const Color toastText = Color(0xFFFFF8EB);

  // Google brand mark.
  static const Color googleBlue = Color(0xFF4285F4);
  static const Color googleGreen = Color(0xFF34A853);
  static const Color googleYellow = Color(0xFFFBBC05);
  static const Color googleRed = Color(0xFFEA4335);

  // Error: the prototype defines none; this is the single new color choice.
  static const Color error = Color(0xFFB3261E);
}
