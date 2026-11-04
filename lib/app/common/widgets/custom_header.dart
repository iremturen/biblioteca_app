import 'package:flutter/material.dart';

import '../../../../core/constants/app_font_size.dart';
import '../../../../core/constants/app_font_weight.dart';
import '../../../../core/constants/app_opacity.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/models/custom_text_model.dart';
import '../../../../core/widgets/custom_text.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.alignment = TextAlign.center,
    this.titleFontSize,
    this.subtitleFontSize,
    this.titleFontWeight,
    this.subtitleFontWeight,
    this.spacing,
    this.titleColor,
    this.subtitleColor,
  });

  final String title;
  final String subtitle;
  final TextAlign alignment;
  final double? titleFontSize;
  final double? subtitleFontSize;
  final FontWeight? titleFontWeight;
  final FontWeight? subtitleFontWeight;
  final double? spacing;
  final Color? titleColor;
  final Color? subtitleColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      spacing: spacing ?? AppSpacing.tiny.value,
      crossAxisAlignment: alignment == TextAlign.center
          ? CrossAxisAlignment.center
          : alignment == TextAlign.right || alignment == TextAlign.end
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        CustomText(
          model: CustomTextModel(
            text: title,
            textAlign: alignment,
            fontSize: titleFontSize ?? AppFontSize.extraLarge.value,
            fontWeight: titleFontWeight ?? AppFontWeight.bold.value,
            color: titleColor ?? colorScheme.onSurface,
          ),
        ),
        CustomText(
          model: CustomTextModel(
            text: subtitle,
            textAlign: alignment,
            fontSize: subtitleFontSize ?? AppFontSize.medium.value,
            fontWeight: subtitleFontWeight,
            color:
                subtitleColor ??
                colorScheme.onSurface.withValues(alpha: AppOpacity.muted.value),
          ),
        ),
      ],
    );
  }
}
