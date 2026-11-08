import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';

/// Yatay filtre çiplerinin seçenek ve renklerini taşır.
class HorizontalFilterChipsModel<T> {
  const HorizontalFilterChipsModel({
    required this.options,
    required this.selectedOption,
    required this.labelBuilder,
    required this.onSelected,
    required this.selectedBackgroundColor,
    required this.unselectedBackgroundColor,
    required this.selectedTextColor,
    required this.unselectedTextColor,
    required this.fontSize,
    required this.chipPadding,
    this.selectedBorderColor,
    this.unselectedBorderColor,
    this.scrollPadding = EdgeInsets.zero,
  });

  final List<T> options;
  final T selectedOption;
  final String Function(T option) labelBuilder;
  final ValueChanged<T> onSelected;
  final Color selectedBackgroundColor;
  final Color unselectedBackgroundColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final Color? selectedBorderColor;
  final Color? unselectedBorderColor;
  final AppFontSize fontSize;
  final EdgeInsetsGeometry chipPadding;
  final EdgeInsetsGeometry scrollPadding;
}
