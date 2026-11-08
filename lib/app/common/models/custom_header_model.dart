import 'package:flutter/material.dart';

/// Başlığın metin ve hizalama ayarlarını taşır.
class CustomHeaderModel {
  const CustomHeaderModel({
    required this.title,
    required this.subtitle,
    this.titleSpans,
    this.alignment = TextAlign.center,
    this.titleFontSize,
    this.subtitleFontSize,
    this.titleFontWeight,
    this.subtitleFontWeight,
    this.spacing,
    this.titleStyle,
    this.subtitleHeight,
    this.titleColor,
    this.subtitleColor,
  });

  final String title;
  final String subtitle;
  final List<InlineSpan>? titleSpans;
  final TextAlign alignment;
  final double? titleFontSize;
  final double? subtitleFontSize;
  final FontWeight? titleFontWeight;
  final FontWeight? subtitleFontWeight;
  final double? spacing;
  final TextStyle? titleStyle;
  final double? subtitleHeight;
  final Color? titleColor;
  final Color? subtitleColor;

  CrossAxisAlignment get crossAxisAlignment => <TextAlign, CrossAxisAlignment>{
    TextAlign.center: CrossAxisAlignment.center,
    TextAlign.right: CrossAxisAlignment.end,
    TextAlign.end: CrossAxisAlignment.end,
    TextAlign.left: CrossAxisAlignment.start,
    TextAlign.start: CrossAxisAlignment.start,
    TextAlign.justify: CrossAxisAlignment.start,
  }[alignment]!;
}
