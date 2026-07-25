import 'package:flutter/material.dart';

class AppStyles {
  // Fonts
  static const String primaryFont = 'Roboto';

  // Spacing / Margins
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  // BorderRadius
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 20.0;
  static const double radiusRound = 100.0;

  // Animation Durations
  static const Duration durationFast = Duration(milliseconds: 200);
  static const Duration durationNormal = Duration(milliseconds: 400);
  static const Duration durationSlow = Duration(milliseconds: 800);

  // Asset Strings (Keys for asset files or mock paths)
  static const String logo = 'assets/images/logo.png';
  static const String compassIcon = 'assets/icons/compass.png';
}
