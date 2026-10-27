import 'package:flutter/material.dart';

class CustomLoadingModel {
  final double size;
  final double? strokeWidth;
  final Color? color;
  final Color? backgroundColor;
  final String? semanticsLabel;

  const CustomLoadingModel({
    required this.size,
    this.strokeWidth,
    this.color,
    this.backgroundColor,
    this.semanticsLabel,
  });
}
