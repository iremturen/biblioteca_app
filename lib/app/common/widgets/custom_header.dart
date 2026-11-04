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
  });

  final String title;
  final String subtitle;
  final TextAlign alignment;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      spacing: AppSpacing.tiny.value,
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
            fontSize: AppFontSize.extraLarge.value,
            fontWeight: AppFontWeight.bold.value,
            color: colorScheme.onSurface,
          ),
        ),
        CustomText(
          model: CustomTextModel(
            text: subtitle,
            textAlign: alignment,
            fontSize: AppFontSize.medium.value,
            color: colorScheme.onSurface.withValues(
              alpha: AppOpacity.muted.value,
            ),
          ),
        ),
      ],
    );
  }
}
