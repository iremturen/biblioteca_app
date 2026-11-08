part of 'common_widgets_imports.dart';

class HorizontalFilterChips<T> extends StatelessWidget {
  const HorizontalFilterChips({super.key, required this.model});

  final HorizontalFilterChipsModel<T> model;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: model.scrollPadding,
    child: Row(
      spacing: AppSpacing.small.value,
      children: model.options
          .map(
            (option) => CustomChip(
              model: CustomChipModel(
                label: model.labelBuilder(option),
                fontSize: model.fontSize,
                padding: model.chipPadding,
                backgroundColor: option == model.selectedOption
                    ? model.selectedBackgroundColor
                    : model.unselectedBackgroundColor,
                textColor: option == model.selectedOption
                    ? model.selectedTextColor
                    : model.unselectedTextColor,
                borderColor: option == model.selectedOption
                    ? model.selectedBorderColor
                    : model.unselectedBorderColor,
                onTap: () => model.onSelected(option),
              ),
            ),
          )
          .toList(growable: false),
    ),
  );
}
