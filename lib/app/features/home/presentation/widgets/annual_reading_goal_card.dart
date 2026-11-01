import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/models/custom_icon_model.dart';
import '../../../../../core/models/custom_text_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../../core/widgets/custom_icon.dart';
import '../../../../../core/widgets/custom_text.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../common/constants/app_strings.dart';
import 'package:biblioteca/core/constants/app_opacity.dart';

class AnnualReadingGoalCard extends StatelessWidget {
  const AnnualReadingGoalCard({
    super.key,
    required this.goal,
    required this.booksCompleted,
    required this.year,
  });

  final int goal;
  final int booksCompleted;
  final int year;

  @override
  Widget build(BuildContext context) {
    final safeGoal = goal > 0 ? goal : 1;
    final progress = (booksCompleted / safeGoal).clamp(0.0, 1.0);
    final percent = (booksCompleted * 100 / safeGoal).floor().clamp(0, 100);
    final booksRemaining = (safeGoal - booksCompleted).clamp(0, safeGoal);
    final hasReachedGoal = booksCompleted >= safeGoal;

    return CustomContainer(
      model: CustomContainerModel(
        padding: EdgeInsets.all(AppSpacing.medium.value),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.small.value,
          children: [
            CustomText(
              model: CustomTextModel(
                text: AppStrings.homeReadingGoalLabel.replaceAll(
                  '{year}',
                  '$year',
                ),
                fontSize: AppFontSize.medium.value,
                fontWeight: AppFontWeight.medium.value,
                color: AppColors.white.withValues(
                  alpha: AppOpacity.strong.value,
                ),
              ),
            ),
            CustomText(
              model: CustomTextModel(
                text: hasReachedGoal
                    ? AppStrings.homeReadingGoalReached
                    : AppStrings.homeReadingGoalHeadline,
                fontSize: AppFontSize.large.value,
                fontWeight: AppFontWeight.bold.value,
                color: AppColors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Row(
                    spacing: AppSpacing.tiny.value,
                    children: [
                      CustomText(
                        model: CustomTextModel(
                          text: '$booksCompleted',
                          fontSize: AppFontSize.extraLarge.value,
                          fontWeight: AppFontWeight.bold.value,
                          color: AppColors.white,
                        ),
                      ),
                      Flexible(
                        child: CustomText(
                          model: CustomTextModel(
                            text:
                                '/ $safeGoal ${AppStrings.onboardingReadingGoalBooks}',
                            fontSize: AppFontSize.medium.value,
                            fontWeight: AppFontWeight.medium.value,
                            color: AppColors.white,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                CustomText(
                  model: CustomTextModel(
                    text: AppStrings.percentValue.replaceAll(
                      '{value}',
                      '$percent',
                    ),
                    fontSize: AppFontSize.large.value,
                    fontWeight: AppFontWeight.bold.value,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(
                AppBorderRadius.circular.value,
              ),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: AppSpacing.small.value,
                color: AppColors.mustardGold,
                backgroundColor: AppColors.white.withValues(
                  alpha: AppSizes.homeGoalTrackOpacity,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: AppSpacing.small.value,
              children: [
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text:
                          '$booksCompleted ${AppStrings.homeReadingGoalCompleted}',
                      fontSize: AppFontSize.small.value,
                      color: AppColors.white.withValues(
                        alpha: AppOpacity.high.value,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: CustomText(
                    model: CustomTextModel(
                      text: hasReachedGoal
                          ? AppStrings.homeReadingGoalReached
                          : '$booksRemaining ${AppStrings.homeReadingGoalRemaining}',
                      fontSize: AppFontSize.small.value,
                      color: AppColors.white.withValues(
                        alpha: AppOpacity.high.value,
                      ),
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            if (hasReachedGoal || progress >= 0.5)
              Row(
                spacing: AppSpacing.small.value,
                children: [
                  CustomIcon(
                    model: CustomIconModel(
                      icon: CupertinoIcons.scope,
                      size: AppFontSize.medium.value,
                      color: AppColors.mustardGold,
                    ),
                  ),
                  CustomText(
                    model: CustomTextModel(
                      text: hasReachedGoal
                          ? AppStrings.homeReadingGoalReached
                          : AppStrings.homeReadingGoalHalfway,
                      fontSize: AppFontSize.small.value,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
