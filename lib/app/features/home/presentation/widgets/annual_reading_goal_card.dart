part of '../home_presentation_imports.dart';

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
    final progressData = AnnualReadingGoalProgressData.calculate(
      goal: goal,
      booksCompleted: booksCompleted,
    );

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
              model: CustomHeaderModel(
                title: AppStrings.homeReadingGoalLabel.replaceAll(
                  '{year}',
                  '$year',
                ),
                subtitle: <AnnualReadingGoalHeadlineView, String>{
                  AnnualReadingGoalHeadlineView.reached:
                      AppStrings.homeReadingGoalReached,
                  AnnualReadingGoalHeadlineView.inProgress:
                      AppStrings.homeReadingGoalHeadline,
                }[progressData.headlineView]!,
                alignment: TextAlign.start,
                titleFontSize: AppFontSize.medium.value,
                subtitleFontSize: AppFontSize.large.value,
                titleFontWeight: AppFontWeight.medium.value,
                titleColor: AppColors.white.withValues(
                  alpha: AppOpacity.strong.value,
                ),
                subtitleColor: AppColors.white,
              ),
            ),
            AnnualReadingGoalProgress(progressData: progressData),
          ],
        ),
      ),
    );
  }
}
