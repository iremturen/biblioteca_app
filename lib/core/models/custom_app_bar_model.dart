import 'package:flutter/material.dart';

/// CustomAppBar başlık, ikon ve görünüm ayarlarını taşır.
class CustomAppBarModel {
  final String? title;
  final Widget? titleWidget;
  final bool centerTitle;
  final bool showBackButton;
  final VoidCallback? onBack;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? titleColor;
  final TextStyle? titleStyle;
  final double? titleFontSize;
  final bool showDivider;

  const CustomAppBarModel({
    this.title,
    this.titleWidget,
    this.centerTitle = false,
    this.showBackButton = false,
    this.onBack,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.titleColor,
    this.titleStyle,
    this.titleFontSize,
    this.showDivider = false,
  });
}
