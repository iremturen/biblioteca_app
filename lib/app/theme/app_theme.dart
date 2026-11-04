import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:flutter/material.dart';

import '../common/constants/app_colors.dart';
import '../../core/constants/app_font_family.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';

/// Uygulamanın Material renk, tipografi ve bileşen varsayılanlarını tanımlar.
abstract final class AppTheme {
  AppTheme._();

  static const TextStyle _heading = TextStyle(
    fontFamily: AppFontFamily.heading,
  );

  static const TextTheme _textTheme = TextTheme(
    displayLarge: _heading,
    displayMedium: _heading,
    displaySmall: _heading,
    headlineLarge: _heading,
    headlineMedium: _heading,
    headlineSmall: _heading,
    titleLarge: _heading,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: AppFontFamily.body,
      textTheme: _textTheme,
      scaffoldBackgroundColor: AppColors.background,

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          borderSide: const BorderSide(color: AppColors.borderGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          borderSide: const BorderSide(color: AppColors.borderGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          borderSide: const BorderSide(color: AppColors.borderGray),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
          borderSide: const BorderSide(color: AppColors.borderGray),
        ),
      ),

      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.terracotta,
        onSecondary: AppColors.white,
        surface: AppColors.background,
        onSurface: AppColors.charcoal,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.softSage,
        circularTrackColor: AppColors.softSage,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.charcoal,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: AppFontFamily.heading,
          fontSize: AppFontSize.medium.value,
          fontWeight: AppFontWeight.medium.value,
          color: AppColors.charcoal,
        ),
      ),

      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
          side: const BorderSide(color: AppColors.borderGray),
        ),
        margin: EdgeInsets.zero,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        ),
      ),
    );
  }
}
