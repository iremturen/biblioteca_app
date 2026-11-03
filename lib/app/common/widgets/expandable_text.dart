import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

/// Uzun metni kısaltıp kullanıcı isteğiyle genişletir.
class ExpandableText extends StatelessWidget {
  final String text;
  final int maxLines;
  final AppFontSize fontSize;
  final double lineHeight;
  final Color? textColor;
  final bool expanded;
  final ValueChanged<bool> onExpandedChanged;

  const ExpandableText({
    super.key,
    required this.text,
    this.maxLines = AppSizes.expandableTextPreviewMaxLines,
    this.fontSize = AppFontSize.medium,
    this.lineHeight = AppSizes.expandableTextLineHeight,
    this.textColor,
    required this.expanded,
    required this.onExpandedChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = expanded;
        final color = textColor ?? Theme.of(context).colorScheme.onSurface;
        final textStyle = DefaultTextStyle.of(context).style.copyWith(
          fontSize: fontSize.value,
          height: lineHeight,
          color: color,
        );
        final textPainter = TextPainter(
          text: TextSpan(text: text, style: textStyle),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: maxLines,
        )..layout(maxWidth: constraints.maxWidth);
        final isLongText = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.tiny.value,
          children: [
            CustomText(
              model: CustomTextModel(
                text: text,
                fontSize: fontSize.value,
                height: lineHeight,
                color: color,
                maxLines: isLongText && !isExpanded ? maxLines : null,
                overflow: isLongText && !isExpanded
                    ? TextOverflow.ellipsis
                    : null,
              ),
            ),
            if (isLongText)
              TextButton(
                onPressed: () {
                  final nextValue = !isExpanded;
                  onExpandedChanged(nextValue);
                },
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                ),
                child: CustomText(
                  model: CustomTextModel(
                    text: isExpanded ? AppStrings.showLess : AppStrings.readAll,
                    style: const TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary,
                    ),
                    fontSize: AppFontSize.small.value,
                    fontWeight: AppFontWeight.bold.value,
                    color: AppColors.primary,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
