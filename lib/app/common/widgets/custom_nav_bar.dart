import 'package:biblioteca/app/common/constants/app_colors.dart';
import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/core/utils/device_size.dart';
import 'package:biblioteca/core/models/custom_bottom_nav_bar_model.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

class CustomBottomNavBar extends StatelessWidget {
  final CustomBottomNavBarModel model;

  const CustomBottomNavBar({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return LiquidGlassTabBar(
      items: [
        for (final item in model.items)
          LiquidGlassTabBarItem(
            icon: item.icon,
            selectedIcon: item.activeIcon,
            label: item.label,
          ),
      ],
      selectedIndex: model.currentIndex,
      onChanged: model.onTap,
      width: DeviceSize.bottomNavWidth(context),
      height: AppSizes.navBarHeight,
      margin: const EdgeInsets.only(bottom: AppSizes.navBarBottomMargin),
      itemStyle: LiquidGlassTabItemStyle(
        selectedColor: model.activeColor ?? AppColors.primary,
        unselectedColor:
            model.inactiveColor ??
            colorScheme.onSurface.withValues(
              alpha: AppSizes.navBarInactiveOpacity,
            ),
        iconSize: AppSizes.navBarIconSize,
      ),
      pillStyle: const LiquidGlassTabPillStyle(
        mode: LiquidGlassPillMode.impellerOnly,
        animated: true,
        color: AppColors.navPill,
        blur: 3,
      ),
      style: LiquidGlassTabBar.defaultStyle.copyWith(
        color: AppColors.glassBackground,
        blur: 14,
        refractionIndex: 1.015,
        shadow: const LiquidGlassShadow(
          blur: 12,
          opacity: 0.16,
          insideGlass: false,
        ),
      ),
    );
  }
}
