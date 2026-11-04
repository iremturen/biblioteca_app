import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_spacing.dart';
import 'custom_chip.dart';

class HorizontalFilterChips<T> extends StatelessWidget {
  const HorizontalFilterChips({
    super.key,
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

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: scrollPadding,
    child: Row(
      spacing: AppSpacing.small.value,
      children: [
        for (final option in options)
          CustomChip(
            label: labelBuilder(option),
            fontSize: fontSize,
            padding: chipPadding,
            backgroundColor: option == selectedOption
                ? selectedBackgroundColor
                : unselectedBackgroundColor,
            textColor: option == selectedOption
                ? selectedTextColor
                : unselectedTextColor,
            borderColor: option == selectedOption
                ? selectedBorderColor
                : unselectedBorderColor,
            onTap: () => onSelected(option),
          ),
      ],
    ),
  );
}
