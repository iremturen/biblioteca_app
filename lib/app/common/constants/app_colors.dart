import 'package:flutter/material.dart';

abstract final class AppColors {
  AppColors._();

  static const Color background = Color(0xFFFCFBF7);
  static const Color white = Color(0xFFFFFFFF);

  // Primary
  static const Color primary = Color(0xFF176B58);

  // Secondary surfaces
  static const Color softSage = Color(0xFFDCEBE4);
  static const Color searchField = Color(0xFFEAF3EE);

  // Accent colors
  static const Color mustardGold = Color(0xFFD99A26);
  static const Color terracotta = Color(0xFFD87736);
  static const Color warmBrown = Color(0xFF9A6136);

  // Text
  static const Color charcoal = Color(0xFF222222);
  static const Color warmGray = Color(0xFF777777);

  // Borders and dividers
  static const Color borderGray = Color(0xFFE5E4DF);
}
