import 'package:flutter/material.dart';

/// A complete Shopora color palette for one brightness mode.
@immutable
class ShoporaPalette {
  const ShoporaPalette({
    required this.brightness,
    required this.ivory,
    required this.card,
    required this.bottomNavSurface,
    required this.ink,
    required this.brandWordmark,
    required this.muted,
    required this.emerald,
    required this.emeraldText,
    required this.emeraldPressed,
    required this.pine,
    required this.pineSurface,
    required this.onPine,
    required this.onAccent,
    required this.mint,
    required this.gold,
    required this.line,
    required this.imagePlaceholder,
    required this.bannerBackground,
    required this.bannerText,
    required this.bannerMuted,
    required this.bannerAccent,
    required this.toastBackground,
    required this.toastText,
    required this.error,
  });

  final Brightness brightness;
  final Color ivory;
  final Color card;
  final Color bottomNavSurface;
  final Color ink;
  final Color brandWordmark;
  final Color muted;
  final Color emerald;
  final Color emeraldText;
  final Color emeraldPressed;

  /// Brand green used for foreground text and icons.
  final Color pine;

  /// Deep green used behind light-on-pine content (brand box, chips, badges).
  final Color pineSurface;
  final Color onPine;
  final Color onAccent;
  final Color mint;
  final Color gold;
  final Color line;
  final Color imagePlaceholder;
  final Color bannerBackground;
  final Color bannerText;
  final Color bannerMuted;
  final Color bannerAccent;
  final Color toastBackground;
  final Color toastText;
  final Color error;

  static const ShoporaPalette light = ShoporaPalette(
    brightness: Brightness.light,
    ivory: Color(0xFFF8F6F1),
    card: Color(0xFFFFFFFF),
    bottomNavSurface: Color(0xFFFCFBF8),
    ink: Color(0xFF17201D),
    brandWordmark: Color(0xFF17201D),
    muted: Color(0xFF575F57),
    emerald: Color(0xFF0F766E),
    emeraldText: Color(0xFF0F766E),
    emeraldPressed: Color(0xFF17483E),
    pine: Color(0xFF17483E),
    pineSurface: Color(0xFF17483E),
    onPine: Color(0xFFFFFFFF),
    onAccent: Color(0xFFFFFFFF),
    mint: Color(0xFFE1EDE6),
    gold: Color(0xFF845B2E),
    line: Color(0xFFE1DDD2),
    imagePlaceholder: Color(0xFFDFD3C1),
    bannerBackground: Color(0xFF332A1B),
    bannerText: Color(0xFFFFF8EB),
    bannerMuted: Color(0xFFF0D4A8),
    bannerAccent: Color(0xFFE2C392),
    toastBackground: Color.fromRGBO(0x21, 0x1B, 0x12, 0.95),
    toastText: Color(0xFFFFF8EB),
    error: Color(0xFFB3261E),
  );

  static const ShoporaPalette dark = ShoporaPalette(
    brightness: Brightness.dark,
    ivory: Color(0xFF121613),
    card: Color(0xFF1C211E),
    bottomNavSurface: Color(0xFF171C19),
    ink: Color(0xFFF2EEE4),
    brandWordmark: Color(0xFFFFFFFF),
    muted: Color(0xFFC7C2B6),
    emerald: Color(0xFF0F766E),
    emeraldText: Color(0xFF9FD4C4),
    emeraldPressed: Color(0xFF0C6961),
    pine: Color(0xFF9FD4C4),
    pineSurface: Color(0xFF17483E),
    onPine: Color(0xFFF7F3EA),
    onAccent: Color(0xFFFFFFFF),
    mint: Color(0xFF1E3329),
    gold: Color(0xFFD8B27C),
    line: Color(0xFF2A322D),
    imagePlaceholder: Color(0xFF2A322D),
    bannerBackground: Color(0xFF242C26),
    bannerText: Color(0xFFFFF8EB),
    bannerMuted: Color(0xFFF0D4A8),
    bannerAccent: Color(0xFFE2C392),
    toastBackground: Color(0xFF2E3A34),
    toastText: Color(0xFFFFF8EB),
    error: Color(0xFFFFB4AB),
  );
}

/// Shopora design-system color tokens, resolved from the active palette.
abstract final class AppColors {
  static ShoporaPalette _active = ShoporaPalette.light;

  static ShoporaPalette get active => _active;

  static void activate(ShoporaPalette palette) => _active = palette;

  static Color get ivory => _active.ivory;
  static Color get card => _active.card;
  static Color get bottomNavSurface => _active.bottomNavSurface;
  static Color get ink => _active.ink;
  static Color get brandWordmark => _active.brandWordmark;
  static Color get muted => _active.muted;
  static Color get emerald => _active.emerald;
  static Color get emeraldText => _active.emeraldText;
  static Color get emeraldPressed => _active.emeraldPressed;
  static Color get pine => _active.pine;
  static Color get pineSurface => _active.pineSurface;
  static Color get onPine => _active.onPine;
  static Color get onAccent => _active.onAccent;
  static Color get mint => _active.mint;
  static Color get gold => _active.gold;
  static Color get line => _active.line;
  static Color get imagePlaceholder => _active.imagePlaceholder;
  static Color get bannerBackground => _active.bannerBackground;
  static Color get bannerText => _active.bannerText;
  static Color get bannerMuted => _active.bannerMuted;
  static Color get bannerAccent => _active.bannerAccent;
  static Color get toastBackground => _active.toastBackground;
  static Color get toastText => _active.toastText;
  static Color get error => _active.error;

  // Fixed brand colors.
  static const Color brandIconGlyph = Color(0xFFF7E9CF);
  static const Color googleBlue = Color(0xFF4285F4);
  static const Color googleGreen = Color(0xFF34A853);
  static const Color googleYellow = Color(0xFFFBBC05);
  static const Color googleRed = Color(0xFFEA4335);
}
