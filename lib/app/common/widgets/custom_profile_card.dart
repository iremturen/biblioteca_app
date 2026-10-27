import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_container_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_profile_card_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_container.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomProfileCard extends StatelessWidget {
  final CustomProfileCardModel model;

  const CustomProfileCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final title = model.title;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small.value,
      children: [
        if (title != null)
          CustomText(
            model: CustomTextModel(
              text: title,
              fontSize: AppFontSize.small.value,
              fontWeight: AppFontWeight.bold.value,
              color: colorScheme.onSurface.withValues(
                alpha: AppSizes.profileCardMutedOpacity,
              ),
            ),
          ),
        CustomContainer(
          model: CustomContainerModel(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color:
                  model.backgroundColor ?? colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(
                AppBorderRadius.extraLarge.value,
              ),
              border: Border.all(
                color: colorScheme.outline.withValues(
                  alpha: AppSizes.profileCardBorderOpacity,
                ),
              ),
            ),
            child: Column(
              children: [
                for (var i = 0; i < model.items.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      color: colorScheme.outline.withValues(
                        alpha: AppSizes.profileCardBorderOpacity,
                      ),
                    ),
                  _buildItem(context, model.items[i]),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildItem(BuildContext context, CustomProfileCardItemModel item) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = item.iconColor ?? colorScheme.primary;

    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.medium.value,
          vertical: AppSpacing.small.value + AppSpacing.tiny.value,
        ),
        child: Row(
          spacing: AppSpacing.medium.value,
          children: [
            CustomContainer(
              model: CustomContainerModel(
                width: AppSizes.profileCardIconBoxSize,
                height: AppSizes.profileCardIconBoxSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconColor.withValues(
                    alpha: AppSizes.profileCardIconBackgroundOpacity,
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
            if (item.showChevron)
              CustomIcon(
                model: CustomIconModel(
                  icon: Icons.chevron_right_rounded,
                  size: AppSizes.profileCardChevronSize,
                  color: colorScheme.onSurface.withValues(
                    alpha: AppSizes.profileCardMutedOpacity,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
