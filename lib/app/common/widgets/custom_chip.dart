part of 'common_widgets_imports.dart';

/// Seçilebilir veya bilgi amaçlı küçük etiket görünümü sunar.
class CustomChip extends StatelessWidget {
  const CustomChip({super.key, required this.model});

  final CustomChipModel model;

  @override
  Widget build(BuildContext context) => Material(
    color: model.backgroundColor,
    shape: StadiumBorder(side: model.borderSide),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: model.onTap,
      borderRadius: BorderRadius.circular(AppBorderRadius.circular.value),
      child: Padding(
        padding:
            model.padding ??
            EdgeInsets.symmetric(
              horizontal: AppSpacing.small.value,
              vertical: AppSpacing.tiny.value,
            ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...model.leadingItems,
            Flexible(
              child: CustomText(
                model: CustomTextModel(
                  text: model.label,
                  fontSize: model.fontSize.value,
                  fontWeight: model.fontWeight.value,
                  color: model.textColor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            ...model.trailingItems,
          ],
        ),
      ),
    ),
  );
}
