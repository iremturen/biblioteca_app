import 'package:flutter/material.dart';

/// Arama alanının girdilerini ve görünüm ayarlarını taşır.
class CustomSearchBarModel {
  const CustomSearchBarModel({
    required this.controller,
    required this.focusNode,
    required this.hasFocus,
    required this.hasText,
    required this.onChanged,
    required this.onClear,
    this.hintText,
    this.verticalPadding,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasFocus;
  final bool hasText;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final String? hintText;
  final double? verticalPadding;
}
