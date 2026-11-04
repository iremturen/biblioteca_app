import 'package:flutter/material.dart';

class AppBottomSheetItem {
  const AppBottomSheetItem({
    required this.label,
    this.onSelected,
    this.isChip = true,
    this.textColor,
    this.trailingIcon,
  });

  final String label;
  final VoidCallback? onSelected;
  final bool isChip;
  final Color? textColor;
  final IconData? trailingIcon;
}
