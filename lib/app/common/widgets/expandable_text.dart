part of 'common_widgets_imports.dart';

/// Uzun metni kısaltıp kullanıcı isteğiyle genişletir.
class ExpandableText extends StatelessWidget {
  final String text;
  final int maxLines;
  final AppFontSize fontSize;
  final double lineHeight;
  final Color? textColor;
  final bool expanded;
  final ValueChanged<bool> onExpandedChanged;
  final ExpandableTextActionView Function(bool hasOverflow, bool expanded)
  actionViewFor;

  const ExpandableText({
    super.key,
    required this.text,
    this.maxLines = AppSizes.expandableTextPreviewMaxLines,
    this.fontSize = AppFontSize.medium,
    this.lineHeight = AppSizes.expandableTextLineHeight,
    this.textColor,
    required this.expanded,
    required this.onExpandedChanged,
    required this.actionViewFor,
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
        final actionView = actionViewFor(
          textPainter.didExceedMaxLines,
          isExpanded,
        );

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
                maxLines: <ExpandableTextActionView, int?>{
                  ExpandableTextActionView.hidden: null,
                  ExpandableTextActionView.expand: maxLines,
                  ExpandableTextActionView.collapse: null,
                }[actionView],
                overflow: <ExpandableTextActionView, TextOverflow?>{
                  ExpandableTextActionView.hidden: null,
                  ExpandableTextActionView.expand: TextOverflow.ellipsis,
                  ExpandableTextActionView.collapse: null,
                }[actionView],
              ),
            ),
            <ExpandableTextActionView, Widget>{
              ExpandableTextActionView.hidden: const SizedBox.shrink(),
              ExpandableTextActionView.expand: ExpandableTextAction(
                label: AppStrings.readAll,
                onPressed: () => onExpandedChanged(true),
              ),
              ExpandableTextActionView.collapse: ExpandableTextAction(
                label: AppStrings.showLess,
                onPressed: () => onExpandedChanged(false),
              ),
            }[actionView]!,
          ],
        );
      },
    );
  }
}

class ExpandableTextAction extends StatelessWidget {
  const ExpandableTextAction({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => CustomTextButton(
    model: CustomTextButtonModel(
      text: label,
      onPressed: onPressed,
      color: AppColors.primary,
      fontSize: AppFontSize.small.value,
      fontWeight: AppFontWeight.bold.value,
      isCompact: true,
    ),
  );
}
