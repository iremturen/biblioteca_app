import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_border_width.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

typedef LiquidGlassMenuTriggerBuilder =
    Widget Function(BuildContext context, MenuController controller);

/// Cam görünümlü açılır menü ve tetikleyicisini oluşturur.
class LiquidGlassMenu extends StatelessWidget {
  final double menuWidth;
  final AlignmentGeometry? alignment;
  final Offset alignmentOffset;
  final List<Widget> menuChildren;
  final LiquidGlassMenuTriggerBuilder triggerBuilder;

  const LiquidGlassMenu({
    super.key,
    required this.menuWidth,
    required this.menuChildren,
    required this.triggerBuilder,
    this.alignment,
    this.alignmentOffset = Offset.zero,
  });

  @override
  Widget build(BuildContext context) => MenuAnchor(
    alignmentOffset: alignmentOffset,
    style: MenuStyle(
      alignment: alignment,
      backgroundColor: const WidgetStatePropertyAll(AppColors.transparent),
      shadowColor: const WidgetStatePropertyAll(AppColors.transparent),
      elevation: const WidgetStatePropertyAll(0),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
    ),
    menuChildren: [
      DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
          border: Border.all(
            color: AppColors.borderGray.withValues(
              alpha: AppOpacity.strong.value,
            ),
            width: AppBorderWidth.normal.value,
          ),
        ),
        child: LiquidGlassLite(
          shape: LiquidGlassShape.continuousRoundedRectangle(
            cornerRadius: AppBorderRadius.extraLarge.value,
          ),
          specular: const LiquidGlassLight.specular(
            thickness: AppSizes.menuSpecularThickness,
            intensity: AppSizes.menuSpecularIntensity,
            color: Colors.white,
          ),
          glow: LiquidGlassLight.glow(
            thickness: AppSpacing.compact.value,
            intensity: AppOpacity.muted.value,
            color: Colors.white,
          ),
          borderAlpha: AppOpacity.high.value,
          blur: AppSpacing.medium.value,
          magnification: AppSizes.menuMagnification,
          color: AppColors.menuGlass,
          child: SizedBox(
            width: menuWidth,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.tiny.value),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: menuChildren,
              ),
            ),
          ),
        ),
      ),
    ],
    builder: (context, controller, child) =>
        triggerBuilder(context, controller),
  );
}

/// Cam menü içinde ikonlu veya metinli bir eylem satırı sunar.
class LiquidGlassMenuItem extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;

  const LiquidGlassMenuItem({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color = AppColors.charcoal,
  });

  @override
  Widget build(BuildContext context) => MenuItemButton(
    onPressed: onPressed,
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size.fromHeight(AppSizes.menuItemHeight),
      ),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.small.value),
      ),
      foregroundColor: WidgetStatePropertyAll(color),
      textStyle: WidgetStatePropertyAll(
        Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: AppFontSize.regular.value,
          fontWeight: AppFontWeight.medium.value,
        ),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        ),
      ),
    ),
    child: Row(
      spacing: AppSpacing.small.value,
      children: [
        if (icon != null) Icon(icon, size: AppFontSize.medium.value),
        Expanded(
          child: CustomText(
            model: CustomTextModel(
              text: label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              color: color,
              fontSize: AppFontSize.regular.value,
              fontWeight: AppFontWeight.medium.value,
            ),
          ),
        ),
      ],
    ),
  );
}
