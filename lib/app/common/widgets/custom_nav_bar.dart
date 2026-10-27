import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_font_weight.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/models/custom_bottom_nav_bar_model.dart';
import 'package:biblioteca/core/models/custom_container_model.dart';
import 'package:biblioteca/core/models/custom_icon_model.dart';
import 'package:biblioteca/core/models/custom_text_model.dart';
import 'package:biblioteca/core/widgets/custom_container.dart';
import 'package:biblioteca/core/widgets/custom_icon.dart';
import 'package:biblioteca/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final CustomBottomNavBarModel model;

  static const Duration animationDuration = Duration(milliseconds: 200);

  const CustomBottomNavBar({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: CustomContainer(
        model: CustomContainerModel(
          height: AppSizes.navBarHeight,
          margin: const EdgeInsets.fromLTRB(
            AppSizes.navBarHorizontalMargin,
            0,
            AppSizes.navBarHorizontalMargin,
            AppSizes.navBarBottomMargin,
          ),
          decoration: BoxDecoration(
            color: model.backgroundColor ?? colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(
              AppBorderRadius.extraLarge.value,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                  alpha: AppSizes.navBarShadowOpacity,
                ),
                blurRadius: AppSizes.navBarShadowBlur,
                offset: const Offset(0, AppSizes.navBarShadowOffsetY),
              ),
            ],
          ),
          child: Row(
            children: [
              for (var i = 0; i < model.items.length; i++)
                _buildItem(context, i),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final colorScheme = Theme.of(context).colorScheme;
    final item = model.items[index];
    final selected = index == model.currentIndex;
    final activeColor = model.activeColor ?? colorScheme.primary;
    final highlighted = item.isHighlighted;
    final color = highlighted
        ? colorScheme.onPrimary
        : selected
        ? activeColor
        : (model.inactiveColor ??
              colorScheme.onSurface.withValues(
                alpha: AppSizes.navBarInactiveOpacity,
              ));

    return Expanded(
      child: InkWell(
        onTap: () => model.onTap(index),
        borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        child: Center(
          child: AnimatedContainer(
            duration: animationDuration,
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: AppSpacing.tiny.value),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.small.value,
              vertical: AppSpacing.small.value,
            ),
            decoration: BoxDecoration(
              color: highlighted
                  ? activeColor
                  : selected
                  ? activeColor.withValues(
                      alpha: AppSizes.navBarSelectedBackgroundOpacity,
                    )
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppBorderRadius.large.value),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.tiny.value,
              children: [
                CustomIcon(
                  model: CustomIconModel(
                    icon: selected ? item.activeIcon : item.icon,
                    size: AppSizes.navBarIconSize,
                    color: color,
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: item.label,
                    fontSize: AppFontSize.tiny.value,
                    fontWeight: selected
                        ? AppFontWeight.bold.value
                        : AppFontWeight.medium.value,
                    color: color,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
