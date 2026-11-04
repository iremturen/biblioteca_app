import 'package:flutter/material.dart';

/// CustomTextButton görünüm ve davranış ayarlarını taşır.
class CustomTextButtonModel {
  final String text;
  final VoidCallback? onPressed;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final EdgeInsetsGeometry? padding;
  final IconData? icon;
  final bool isCompact;
  final bool underline;

  const CustomTextButtonModel({
    this.text = '',
    this.onPressed,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.padding,
    this.icon,
    this.isCompact = false,
    this.underline = true,
  });
}
