import 'package:flutter/material.dart';

/// Color tokens extracted from the Ordary Color Palette image and Figma file.
abstract class AppColors {
  AppColors._();

  // Brand Colors (from Color Palette)
  /// Labeled "Primary Blue" in the palette image, actual hex is #F43A3D (red).
  static const Color primary = Color(0xFFF43A3D);

  /// #F43A3D at 20% opacity.
  static const Color primaryLight = Color(0x33F43A3D);

  /// Very soft red tint used in several Figma screens (8 fills).
  static const Color primarySoft = Color(0xFFFEEAEA);

  /// #EAF2F7
  static const Color secondaryLight = Color(0xFFEAF2F7);

  // Interface Colors (from Color Palette)
  static const Color background = Color(0xFFF5F2FA);
  static const Color card = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFDED8E8);
  static const Color mainText = Color(0xFF000000);
  static const Color placeholderText = Color(0xFFA09AA7);

  // Status Colors (from Color Palette)
  static const Color success = Color(0xFF16B77A);
  static const Color warning = Color(0xFFF5A000);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF159AD6);

  // Additional neutrals frequently used across Figma screens
  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFFCFAFF);
  static const Color surfaceMuted = Color(0xFFF3F0F7);
  static const Color surfaceSubtle = Color(0xFFF2EFF6);
  static const Color splashBackground = Color(0xFFF7F8FC);
  static const Color borderLight = Color(0xFFECE7F2);
  static const Color borderSoft = Color(0xFFE8E3ED);

  static const Color textDark = Color(0xFF292238);
  static const Color textNavy = Color(0xFF202436);
  static const Color textCharcoal = Color(0xFF302A3A);
  static const Color textSecondary = Color(0xFF817A8B);
  static const Color textMuted = Color(0xFF8B91A3);
  static const Color textBody = Color(0xFF393244);

  // Legacy Figma paint styles (not actively used on the Color Palette)
  static const Color legacyPrime = Color(0xFFA7268D);
  static const Color legacySecondary = Color(0xFF03D2FC);
}
