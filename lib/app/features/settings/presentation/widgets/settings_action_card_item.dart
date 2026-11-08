part of '../settings_presentation_imports.dart';

class SettingsActionCardItem extends StatelessWidget {
  const SettingsActionCardItem({super.key, required this.item});

  final SettingsActionItemModel item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = item.iconColor ?? AppColors.terracotta;
    return Column(
      children: [
        InkWell(
          onTap: item.onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.medium.value,
              vertical: AppSpacing.small.value + AppSpacing.tiny.value,
            ),
            child: Row(
              children: [
                CustomContainer(
                  model: CustomContainerModel(
                    width: AppSizes.profileCardIconBoxSize,
                    height: AppSizes.profileCardIconBoxSize,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: iconColor.withValues(
                        alpha: AppOpacity.subtle.value,
                      ),
                      borderRadius: BorderRadius.circular(
                        AppBorderRadius.large.value,
                      ),
                    ),
                    child: CustomIcon(
                      model: CustomIconModel(
                        icon: item.icon,
                        size: AppSizes.profileCardIconSize,
                        color: iconColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.medium.value),
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text: item.title,
                      fontSize: AppFontSize.medium.value,
                      fontWeight: AppFontWeight.medium.value,
                      color: colorScheme.onSurface,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                <bool, Widget>{
                  true: Padding(
                    padding: EdgeInsets.only(left: AppSpacing.medium.value),
                    child: CustomIcon(
                      model: CustomIconModel(
                        icon: CupertinoIcons.chevron_right,
                        size: AppLoadingSize.small.value,
                        color: colorScheme.onSurface.withValues(
                          alpha: AppOpacity.muted.value,
                        ),
                      ),
                    ),
                  ),
                  false: const SizedBox.shrink(),
                }[item.showChevron]!,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
