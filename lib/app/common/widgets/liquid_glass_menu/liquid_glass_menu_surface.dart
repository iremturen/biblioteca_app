part of '../common_widgets_imports.dart';

/// İçeriğin arkasında cam efektli yüzey oluşturur.
class LiquidGlassMenuSurface extends StatelessWidget {
  const LiquidGlassMenuSurface({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = AppBorderRadius.extraLarge.value;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: AppColors.white,
          width: AppBorderWidth.normal.value,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: AppOpacity.light.value),
            blurRadius: AppSpacing.medium.value,
            offset: Offset(0, AppSpacing.small.value),
          ),
        ],
      ),
      child: LiquidGlassLens(
        style: LiquidGlassStyle(
          shape: LiquidGlassShape.continuousRoundedRectangle(
            cornerRadius: radius,
          ),
          specular: const LiquidGlassLight.specular(
            thickness: AppSizes.menuSurfaceSpecularThickness,
            intensity: AppSizes.menuSurfaceSpecularIntensity,
            color: Colors.white,
          ),
          glow: LiquidGlassLight.glow(
            thickness: AppSpacing.medium.value,
            intensity: AppOpacity.high.value,
            color: Colors.white,
          ),
          refractionIndex: AppSizes.menuSurfaceRefractionIndex,
          refractionWidth: AppSpacing.medium.value,
          magnification: AppSizes.menuSurfaceMagnification,
          blur: AppSizes.menuSurfaceBlur,
          color: AppColors.menuSurface,
          shadow: LiquidGlassShadow(
            blur: AppSpacing.medium.value,
            opacity: AppOpacity.light.value,
            cornerRadius: radius,
            insideGlass: false,
          ),
        ),
        child: child,
      ),
    );
  }
}
