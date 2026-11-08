part of '../common_widgets_imports.dart';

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
