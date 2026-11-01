import 'package:flutter/material.dart';

import '../../../core/constants/app_border_radius.dart';
import '../../../core/constants/app_opacity.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_container_model.dart';
import '../../../core/widgets/custom_container.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

/// Okuma hedefi kartındaki kitap illüstrasyonunu çizer.
class GoalBookIllustration extends StatelessWidget {
  const GoalBookIllustration({super.key});

  static const double bookWidth = AppSizes.readingGoalBookWidth;
  static const double bookHeight = AppSizes.readingGoalBookHeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: bookWidth + AppSpacing.medium.value,
      height: bookHeight,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 0,
            bottom: AppSpacing.extraSmall.value,
            child: Transform.rotate(
              angle: -AppSizes.readingGoalBookTilt,
              child: CustomContainer(
                model: CustomContainerModel(
                  width: bookWidth - AppSpacing.small.value,
                  height:
                      bookHeight - AppSpacing.compact.value,
                  decoration: BoxDecoration(
                    color: AppColors.softSage,
                    borderRadius: BorderRadius.circular(
                      AppBorderRadius.medium.value,
                    ),
                  ),
                ),
              ),
            ),
          ),
          CustomContainer(
            model: CustomContainerModel(
              width: bookWidth,
              height: bookHeight,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(
                  AppBorderRadius.medium.value,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(
                      alpha: AppOpacity.light.value,
                    ),
                    blurRadius: AppSpacing.medium.value,
                    offset: Offset(0, AppSpacing.small.value),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  const Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: CustomContainer(
                      model: CustomContainerModel(
                        width: AppSizes.readingGoalSpineWidth,
                        decoration: BoxDecoration(
                          color: AppColors.welcomeDeepGreen,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.compact.value,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: CustomContainer(
                        model: CustomContainerModel(
                          width: AppSpacing.small.value,
                          height: AppSizes.readingGoalBookmarkHeight,
                          decoration: BoxDecoration(
                            color: AppColors.mustardGold,
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(
                                AppBorderRadius.small.value,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

