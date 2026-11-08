part of '../settings_presentation_imports.dart';

class SettingsActionCard extends StatelessWidget {
  final SettingsActionCardModel model;

  const SettingsActionCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final title = model.title;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        <bool, Widget>{
          true: Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.small.value),
            child: CustomText(
              model: CustomTextModel(
                text: title ?? '',
                fontSize: AppFontSize.small.value,
                fontWeight: AppFontWeight.bold.value,
                color: colorScheme.onSurface.withValues(
                  alpha: AppOpacity.muted.value,
                ),
              ),
            ),
          ),
          false: const SizedBox.shrink(),
        }[title != null]!,
        CustomContainer(
          model: CustomContainerModel(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: model.backgroundColor ?? AppColors.background,
              borderRadius: BorderRadius.circular(
                AppBorderRadius.extraLarge.value,
              ),
              border: Border.all(color: AppColors.borderGray),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: model.items.length,
              itemBuilder: (context, index) =>
                  SettingsActionCardItem(item: model.items[index]),
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, color: AppColors.borderGray),
            ),
          ),
        ),
      ],
    );
  }
}
