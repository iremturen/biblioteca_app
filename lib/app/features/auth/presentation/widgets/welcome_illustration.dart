import 'package:flutter/material.dart';
import 'package:biblioteca/core/constants/app_font_size.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';
import 'package:biblioteca/core/constants/app_spacing.dart';

import '../../../../../core/constants/app_font_family.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_assets.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';

class WelcomeIllustration extends StatelessWidget {
  final double height;

  const WelcomeIllustration({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    final circleSize = height * AppSizes.welcomeIllustrationCircleFactor;
    final logoSize = height * AppSizes.welcomeTransparentLogoScale;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: AppSpacing.tiny.value,
      children: [
        Stack(
          alignment: Alignment.center,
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
            Align(
              alignment: Alignment.topCenter,
              heightFactor: AppSizes.welcomeIllustrationVisibleFactor,
              child: Image.asset(
                AppAssets.appIcon,
                width: logoSize,
                height: logoSize,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
        CustomText(
          model: CustomTextModel(
            text: AppStrings.welcomeTitle,
            textAlign: TextAlign.center,
            fontSize: AppSizes.welcomeBrandDisplayFontSize,
            fontWeight: AppFontWeight.bold.value,
            style: const TextStyle(
              fontFamily: AppFontFamily.heading,
              fontStyle: FontStyle.italic,
            ),
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
