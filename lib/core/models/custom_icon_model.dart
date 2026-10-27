import 'package:flutter/material.dart';

class CustomIconModel {
  final IconData? icon;
  final double? size;
  final Color? color;
  final VoidCallback? onPressed;
  final String? tooltip;
  final EdgeInsetsGeometry? padding;

  const CustomIconModel({
    this.icon,
    this.size,
    this.color,
    this.onPressed,
    this.tooltip,
    this.padding,
  });
}
