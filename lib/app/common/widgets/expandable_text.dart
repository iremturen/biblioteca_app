import 'package:flutter/material.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class ExpandableText extends StatefulWidget {
  const ExpandableText({
    super.key,
    required this.text,
    this.maxLines = AppSizes.expandableTextPreviewMaxLines,
    this.fontSize = AppFontSize.medium,
    this.lineHeight = AppSizes.expandableTextLineHeight,
    this.textColor,
    this.expanded,
    this.onExpandedChanged,
  });

  final String text;
  final int maxLines;
  final AppFontSize fontSize;
  final double lineHeight;
  final Color? textColor;
  final bool? expanded;
  final ValueChanged<bool>? onExpandedChanged;

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;

  bool get _isCurrentlyExpanded => widget.expanded ?? _isExpanded;

  void _toggleExpanded() {
    final nextValue = !_isCurrentlyExpanded;
    if (widget.onExpandedChanged case final onChanged?) {
      onChanged(nextValue);
    } else {
      setState(() => _isExpanded = nextValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final color =
            widget.textColor ?? Theme.of(context).colorScheme.onSurface;
        final textStyle = DefaultTextStyle.of(context).style.copyWith(
          fontSize: widget.fontSize.value,
          height: widget.lineHeight,
          color: color,
        );
        final textPainter = TextPainter(
          text: TextSpan(text: widget.text, style: textStyle),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: widget.maxLines,
        )..layout(maxWidth: constraints.maxWidth);
        final isLongText = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.tiny.value,
          children: [
            CustomText(
              model: CustomTextModel(
                text: widget.text,
                fontSize: widget.fontSize.value,
                height: widget.lineHeight,
                color: color,
                maxLines: isLongText && !_isCurrentlyExpanded
                    ? widget.maxLines
                    : null,
                overflow: isLongText && !_isCurrentlyExpanded
                    ? TextOverflow.ellipsis
                    : null,
              ),
            ),
            if (isLongText)
              TextButton(
                onPressed: _toggleExpanded,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                ),
                child: CustomText(
                  model: CustomTextModel(
                    text: _isCurrentlyExpanded
                        ? AppStrings.showLess
                        : AppStrings.readAll,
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
