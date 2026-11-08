part of 'common_widgets_imports.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key, required this.model});

  final CustomHeaderModel model;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      spacing: model.spacing ?? AppSpacing.tiny.value,
      crossAxisAlignment: model.crossAxisAlignment,
      children: [
        CustomText(
          model: CustomTextModel(
            text: model.title,
            spans: model.titleSpans,
            textAlign: model.alignment,
            fontSize: model.titleFontSize ?? AppFontSize.extraLarge.value,
            fontWeight: model.titleFontWeight ?? AppFontWeight.bold.value,
            color: model.titleColor ?? colorScheme.onSurface,
            style: model.titleStyle,
          ),
        ),
        CustomText(
          model: CustomTextModel(
            text: model.subtitle,
            textAlign: model.alignment,
            fontSize: model.subtitleFontSize ?? AppFontSize.medium.value,
            fontWeight: model.subtitleFontWeight,
            height: model.subtitleHeight,
            color:
                model.subtitleColor ??
                colorScheme.onSurface.withValues(alpha: AppOpacity.muted.value),
          ),
        ),
      ],
    );
  }
}
