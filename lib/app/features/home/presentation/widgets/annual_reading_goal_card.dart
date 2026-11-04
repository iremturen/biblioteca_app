import 'package:flutter/material.dart';

import '../../../../../core/constants/app_border_radius.dart';
import '../../../../../core/constants/app_font_size.dart';
import '../../../../../core/constants/app_font_weight.dart';
import '../../../../../core/constants/app_opacity.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/models/custom_container_model.dart';
import '../../../../../core/widgets/custom_container.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/custom_header.dart';
import 'annual_reading_goal_progress.dart';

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
          spacing: AppSpacing.medium.value,
          children: [
            CustomHeader(
              title: AppStrings.homeReadingGoalLabel.replaceAll(
                '{year}',
                '$year',
              ),
              subtitle: hasReachedGoal
                  ? AppStrings.homeReadingGoalReached
                  : AppStrings.homeReadingGoalHeadline,
              alignment: TextAlign.start,
              titleFontSize: AppFontSize.medium.value,
              subtitleFontSize: AppFontSize.large.value,
              titleFontWeight: AppFontWeight.medium.value,
              titleColor: AppColors.white.withValues(
                alpha: AppOpacity.strong.value,
              ),
              subtitleColor: AppColors.white,
            ),
            AnnualReadingGoalProgress(
              goal: goal,
              booksCompleted: booksCompleted,
            ),
          ],
        ),
      ),
    );
  }
}
