part of '../home_presentation_imports.dart';

class AnnualReadingGoalProgress extends StatelessWidget {
  const AnnualReadingGoalProgress({
    super.key,
    required this.goal,
    required this.booksCompleted,
  });

  final int goal;
  final int booksCompleted;

  @override
  Widget build(BuildContext context) {
    final goalValues = (goal: goal, booksCompleted: booksCompleted);
    final safeGoal = goalValues.safeGoal;
    final progress = goalValues.progress;
    final percent = goalValues.percent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.small.value,
      children: [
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
                text: AppStrings.percentValue.replaceAll('{value}', '$percent'),
                fontSize: AppFontSize.large.value,
                fontWeight: AppFontWeight.bold.value,
                color: AppColors.white,
              ),
            ),
          ],
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppBorderRadius.circular.value),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: AppSpacing.small.value,
            color: AppColors.mustardGold,
            backgroundColor: AppColors.white.withValues(
              alpha: AppSizes.homeGoalTrackOpacity,
            ),
          ),
        ),
        <HomeGoalMilestone, Widget>{
          HomeGoalMilestone.none: const SizedBox.shrink(),
          HomeGoalMilestone.halfway: _milestone(goalValues.milestoneText),
          HomeGoalMilestone.reached: _milestone(goalValues.milestoneText),
        }[goalValues.milestone]!,
      ],
    );
  }

  Widget _milestone(String text) => Row(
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
          text: text,
          fontSize: AppFontSize.small.value,
          color: AppColors.white,
        ),
      ),
    ],
  );
}
