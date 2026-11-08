part of 'common_widgets_imports.dart';

/// Uygulamanın cam efektli alt gezinme çubuğunu oluşturur.
class CustomBottomNavBar extends StatelessWidget {
  final CustomBottomNavBarModel model;

  const CustomBottomNavBar({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final barShape = LiquidGlassShape.continuousRoundedRectangle(
      cornerRadius: AppBorderRadius.large.value,
    );
    return SafeArea(
      top: false,
      child: LiquidGlassTabBar(
        items: model.items
            .map(
              (item) => LiquidGlassTabBarItem(
                icon: item.icon,
                selectedIcon: item.activeIcon,
                label: item.label,
                labelBuilder: (context, label) => CustomText(
                  model: CustomTextModel(
                    text: label.text ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                    style: label.textStyle,
                  ),
                ),
              ),
            )
            .toList(growable: false),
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
