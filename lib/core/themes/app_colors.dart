import 'package:flutter/material.dart';

class AppColors {
  static const customLight = CustomColors(
    lightText: Color(0xFFBBBBBB),
    black: Color(0xFF111111),
    liveBadgeBackground: Color(0xFFE8F8F2),
    liveBadgeDot: Color(0xFF1D9E75),
    liveBadgeText: Color(0xFF0F6E56),
  );

  static const customDark = CustomColors(
    lightText: Color(0xFFBBBBBB),
    black: Color(0xFF111111),
    liveBadgeBackground: Color(0xFFE8F8F2),
    liveBadgeDot: Color(0xFF1D9E75),
    liveBadgeText:Color(0xFF0F6E56),
  );

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF6C5CE7),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF5F3FF),
    onPrimaryContainer: Color(0xFF534AB7),

    secondary: Color(0xFF1D9E75),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE8F8F2),
    onSecondaryContainer: Color(0xFF0F6E56),

    tertiary: Color(0xFFF59E0B),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFFBEB),
    onTertiaryContainer: Color(0xFF854F0B),

    error: Color(0xFFE53E3E),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFF0F0),
    onErrorContainer: Color(0xFFA32D2D),

    background: Color(0xFFF2F2F7),
    // Page background
    onBackground: Color(0xFF111111),
    surface: Color(0xFFFFFFFF),
    // Card background
    onSurface: Color(0xFF111111),

    surfaceVariant: Color(0xFFF9F8FF),
    onSurfaceVariant: Color(0xFF999999),
    outline: Color(0xFFE8E4FF),
    // Input/Border color
    outlineVariant: Color(0xFFF0EEFF),

    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF1C1C1E),
    onInverseSurface: Color(0xFFF4EFF4),
    inversePrimary: Color(0xFFD0BCFF),
  );

  // Dark color scheme (Constructed to complement the brand)
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFA29BFE),
    // Lighter purple for dark mode
    onPrimary: Color(0xFF21005D),
    primaryContainer: Color(0xFF3B328C),
    onPrimaryContainer: Color(0xFFEADDFF),

    secondary: Color(0xFF34D399),
    onSecondary: Color(0xFF003926),
    secondaryContainer: Color(0xFF065F46),
    onSecondaryContainer: Color(0xFFD1FAE5),

    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    background: Color(0xFF111111),
    onBackground: Color(0xFFE6E1E5),
    surface: Color(0xFF1C1C1E),
    onSurface: Color(0xFFE6E1E5),
    outline: Color(0xFF49454F),
  );
}

class CustomColors {
  final Color lightText;
  final Color black;
  final Color liveBadgeBackground;
  final Color liveBadgeDot;
  final Color liveBadgeText;

  const CustomColors({
    required this.lightText,
    required this.black,
    required this.liveBadgeBackground,
    required this.liveBadgeDot,
    required this.liveBadgeText,
  });
}
