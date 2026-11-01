import 'package:flutter/material.dart';

abstract final class AppColors {
  AppColors._();

  static const Color transparent = Colors.transparent;
  static const Color background = Color(0xFFFCFBF7);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Primary
  static const Color primary = Color(0xFF176B58);
  static const Color welcomeDeepGreen = Color(0xFF104D43);

  // Secondary surfaces
  static const Color softSage = Color(0xFFDCEBE4);
  static const Color searchField = Color(0xFFEAF3EE);

  // Accent colors
  static const Color mustardGold = Color(0xFFD99A26);
  static const Color terracotta = Color(0xFFD87736);

  // Text
  static const Color charcoal = Color(0xFF222222);
  static const Color warmGray = Color(0xFF777777);

  // Borders and dividers
  static const Color borderGray = Color(0xFFE5E4DF);

  // Translucent surfaces and shadows
  static const Color glassBackground = Color(0xE6FCFBF7);
  static const Color menuGlass = Color(0x99FCFBF7);
  static const Color menuSurface = Color(0xD9FCFBF7);
  static const Color navPill = Color(0x4D176B58);
  static const Color coverShadow = Color(0x1A000000);
}
