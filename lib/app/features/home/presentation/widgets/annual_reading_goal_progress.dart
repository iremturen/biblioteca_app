part of '../home_presentation_imports.dart';

class AnnualReadingGoalProgress extends StatelessWidget {
  const AnnualReadingGoalProgress({super.key, required this.progressData});

  final AnnualReadingGoalProgressData progressData;

  @override
  Widget build(BuildContext context) {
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
                      text: '${progressData.booksCompleted}',
                      fontSize: AppFontSize.extraLarge.value,
                      fontWeight: AppFontWeight.bold.value,
                      color: AppColors.white,
                    ),
                  ),
                  Flexible(
                    child: CustomText(
                      model: CustomTextModel(
                        text:
                            '/ ${progressData.goal} ${AppStrings.onboardingReadingGoalBooks}',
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
                  '${progressData.percent}',
                ),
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
            value: progressData.progress,
            minHeight: AppSpacing.small.value,
            color: AppColors.mustardGold,
            backgroundColor: AppColors.white.withValues(
              alpha: AppSizes.homeGoalTrackOpacity,
            ),
          ),
        ),
        ...<AnnualReadingGoalMilestoneView, List<Widget>>{
          AnnualReadingGoalMilestoneView.hidden: const [],
          AnnualReadingGoalMilestoneView.halfway: [
            _milestone(AppStrings.homeReadingGoalHalfway),
          ],
          AnnualReadingGoalMilestoneView.reached: [
            _milestone(AppStrings.homeReadingGoalReached),
          ],
        }[progressData.milestoneView]!,
      ],
    );
  }

  Widget _milestone(String message) => Row(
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
          text: message,
          fontSize: AppFontSize.small.value,
          color: AppColors.white,
        ),
      ),
    ],
  );
}
