import 'package:flutter/material.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../constants/app_colors.dart';

/// Etiket çipinin metin, renk ve ikon sunumunu taşır.
class CustomChipModel {
  const CustomChipModel({
    required this.label,
    this.onTap,
    this.backgroundColor = AppColors.softSage,
    this.textColor = AppColors.primary,
    this.borderColor,
    this.leadingIcon,
    this.trailingIcon,
    this.fontSize = AppFontSize.small,
    this.fontWeight = AppFontWeight.medium,
    this.padding,
  });

  final String label;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final AppFontSize fontSize;
  final AppFontWeight fontWeight;
  final EdgeInsetsGeometry? padding;

  List<Widget> get leadingItems => <bool, List<Widget>>{
    true: [
      CustomIcon(
        model: CustomIconModel(
          icon: leadingIcon,
          size: AppFontSize.small.value,
          color: textColor,
        ),
      ),
      SizedBox(width: AppSpacing.small.value),
    ],
    false: const [],
  }[leadingIcon != null]!;

  List<Widget> get trailingItems => <bool, List<Widget>>{
    true: [
      SizedBox(width: AppSpacing.small.value),
      CustomIcon(
        model: CustomIconModel(
          icon: trailingIcon,
          size: AppFontSize.small.value,
          color: textColor,
        ),
      ),
    ],
    false: const [],
  }[trailingIcon != null]!;

  BorderSide get borderSide => <bool, BorderSide>{
    true: BorderSide(color: borderColor ?? Colors.transparent),
    false: BorderSide.none,
  }[borderColor != null]!;
}
