import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_font_size.dart';
import '../../../core/constants/app_font_weight.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../constants/app_colors.dart';

typedef LiquidGlassMenuTriggerBuilder =
    Widget Function(BuildContext context, MenuController controller);

class LiquidGlassMenu extends StatelessWidget {
  const LiquidGlassMenu({
    super.key,
    required this.menuWidth,
    required this.menuChildren,
    required this.triggerBuilder,
    this.alignment,
    this.alignmentOffset = Offset.zero,
  });

  final double menuWidth;
  final AlignmentGeometry? alignment;
  final Offset alignmentOffset;
  final List<Widget> menuChildren;
  final LiquidGlassMenuTriggerBuilder triggerBuilder;

  @override
  Widget build(BuildContext context) => MenuAnchor(
    alignmentOffset: alignmentOffset,
    style: MenuStyle(
      alignment: alignment,
      backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      elevation: const WidgetStatePropertyAll(0),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
    ),
    menuChildren: [
      DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
          border: Border.all(
            color: AppColors.borderGray.withValues(alpha: 0.8),
            width: 0.8,
          ),
        ),
        child: LiquidGlassLite(
          shape: LiquidGlassShape.continuousRoundedRectangle(
            cornerRadius: AppBorderRadius.extraLarge.value,
          ),
          specular: const LiquidGlassLight.specular(
            thickness: 6,
            intensity: 1.35,
            color: Colors.white,
          ),
          glow: const LiquidGlassLight.glow(
            thickness: 12,
            intensity: 0.7,
            color: Colors.white,
          ),
          borderAlpha: 0.9,
          blur: 18,
          magnification: 1.04,
          color: const Color(0x99FCFBF7),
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

class LiquidGlassMenuItem extends StatelessWidget {
  const LiquidGlassMenuItem({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color = AppColors.charcoal,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;

  @override
  Widget build(BuildContext context) => MenuItemButton(
    onPressed: onPressed,
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(38)),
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
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18),
          SizedBox(width: AppSpacing.small.value),
        ],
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
