import 'package:flutter/material.dart';

/// CustomImage kaynak, boyut ve placeholder ayarlarını taşır.
class CustomImageModel {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;
  final Color? backgroundColor;

  const CustomImageModel({
    this.imageUrl,
    this.width,
    this.height,
    this.fit,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
    this.backgroundColor,
  });
}
