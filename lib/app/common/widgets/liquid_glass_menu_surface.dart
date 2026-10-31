import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/constants/app_border_radius.dart';
import '../constants/app_colors.dart';

class LiquidGlassMenuSurface extends StatelessWidget {
  const LiquidGlassMenuSurface({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = AppBorderRadius.extraLarge.value;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LiquidGlassLens(
        style: LiquidGlassStyle(
          shape: LiquidGlassShape.continuousRoundedRectangle(
            cornerRadius: radius,
          ),
          specular: const LiquidGlassLight.specular(
            thickness: 7,
            intensity: 1.7,
            color: Colors.white,
          ),
          glow: const LiquidGlassLight.glow(
            thickness: 14,
            intensity: 0.9,
            color: Colors.white,
          ),
          refractionIndex: 1.12,
          refractionWidth: 16,
          magnification: 1.05,
          blur: 20,
          color: const Color(0xD9FCFBF7),
          shadow: LiquidGlassShadow(
            blur: 14,
            opacity: 0.2,
            cornerRadius: radius,
            insideGlass: false,
          ),
        ),
        child: child,
      ),
    );
  }
}
