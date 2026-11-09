import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

/// CustomButton görünüm ve davranış ayarlarını taşır.
class CustomButtonModel {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final BorderSide? side;
  final TextStyle? textStyle;
  final IconData? icon;
  final double? iconSize;
  final bool isLoading;
  final bool isExpanded;

  double get contentSpacing => icon == null ? 0 : AppSpacing.small.value;

  const CustomButtonModel({
    this.text = '',
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.side,
    this.textStyle,
    this.icon,
    this.iconSize,
    this.isLoading = false,
    this.isExpanded = false,
  });
}
