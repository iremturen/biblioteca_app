import 'package:flutter/material.dart';

/// CustomText içerik ve metin stili ayarlarını taşır.
class CustomTextModel {
  final String text;
  final List<InlineSpan>? spans;
  final TextStyle? style;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final double? height;

  const CustomTextModel({
    this.text = '',
    this.spans,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.height,
  });
}
