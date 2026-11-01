import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/utils/device_size.dart';
import 'package:biblioteca/core/models/custom_bottom_nav_bar_model.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:biblioteca/core/constants/app_border_radius.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class CustomBottomNavBar extends StatelessWidget {
  final CustomBottomNavBarModel model;

  const CustomBottomNavBar({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // The scaffold shrinks its body and clears the keyboard inset, so a
    // bottom-aligned bar would rise with the keyboard. Shift it back by the
    // raw inset so it stays on the screen edge, under the keyboard.
    final view = View.of(context);
    final keyboardInset = view.viewInsets.bottom / view.devicePixelRatio;
    final barShape = LiquidGlassShape.continuousRoundedRectangle(
      cornerRadius: AppBorderRadius.large.value,
    );
    return Transform.translate(
      offset: Offset(0, keyboardInset),
      child: LiquidGlassTabBar(
        items: [
          for (final item in model.items)
            LiquidGlassTabBarItem(
              icon: item.icon,
              selectedIcon: item.activeIcon,
              label: item.label,
              labelBuilder: (context, label) => Text(
                label.text ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: label.textStyle,
              ),
            ),
        ],
        selectedIndex: model.currentIndex,
        onChanged: model.onTap,
        width: DeviceSize.bottomNavWidth(context),
        height: AppSizes.navBarHeight,
        margin: EdgeInsets.only(bottom: AppSpacing.compact.value),
        itemStyle: LiquidGlassTabItemStyle(
          selectedColor: model.activeColor ?? AppColors.primary,
          unselectedColor:
              model.inactiveColor ??
              colorScheme.onSurface.withValues(
                alpha: AppSizes.navBarInactiveOpacity,
              ),
          iconSize: AppSpacing.large.value,
        ),
        pillStyle: LiquidGlassTabPillStyle(
          mode: LiquidGlassPillMode.impellerOnly,
          animated: true,
          color: AppColors.navPill,
          blur: AppSizes.navBarPillBlur,
          shape: barShape,
        ),
        style: LiquidGlassTabBar.defaultStyle.copyWith(
          shape: barShape,
          color: AppColors.glassBackground,
          blur: AppSpacing.medium.value,
          refractionIndex: AppSizes.navBarRefractionIndex,
          shadow: LiquidGlassShadow(
            blur: AppSpacing.compact.value,
            opacity: AppOpacity.light.value,
            insideGlass: false,
          ),
        ),
      ),
    );
  }
}
