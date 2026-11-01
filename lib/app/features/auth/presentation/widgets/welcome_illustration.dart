import 'package:flutter/material.dart';

import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../common/constants/app_assets.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class WelcomeIllustration extends StatelessWidget {
  const WelcomeIllustration({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    final circleSize = height * AppSizes.welcomeIllustrationCircleFactor;
    final logoSize = height * AppSizes.welcomeTransparentLogoScale;

    return Align(
      alignment: Alignment.topCenter,
      heightFactor: AppSizes.welcomeIllustrationVisibleFactor,
      child: SizedBox(
        height: height,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            CustomContainer(
              model: CustomContainerModel(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.softSage, AppColors.searchField],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(
                        alpha: AppOpacity.subtle.value,
                      ),
                      blurRadius: AppFontSize.extraLarge.value,
                      offset: Offset(0, AppSpacing.compact.value),
                    ),
                  ],
                ),
              ),
            ),
            Image.asset(
              AppAssets.appIcon,
              width: logoSize,
              height: logoSize,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
