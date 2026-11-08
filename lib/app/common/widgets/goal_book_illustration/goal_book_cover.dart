part of '../common_widgets_imports.dart';

class GoalBookCover extends StatelessWidget {
  const GoalBookCover({super.key});

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      width: AppSizes.readingGoalBookWidth,
      height: AppSizes.readingGoalBookHeight,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppBorderRadius.medium.value),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: AppOpacity.light.value),
            blurRadius: AppSpacing.medium.value,
            offset: Offset(0, AppSpacing.small.value),
          ),
        ],
      ),
      child: const Stack(children: [GoalBookSpine(), GoalBookBookmark()]),
    ),
  );
}

class GoalBookSpine extends StatelessWidget {
  const GoalBookSpine({super.key});

  @override
  Widget build(BuildContext context) => const Positioned(
    left: 0,
    top: 0,
    bottom: 0,
    child: CustomContainer(
      model: CustomContainerModel(
        width: AppSizes.readingGoalSpineWidth,
        decoration: BoxDecoration(color: AppColors.welcomeDeepGreen),
      ),
    ),
  );
}

class GoalBookBookmark extends StatelessWidget {
  const GoalBookBookmark({super.key});

  @override
  Widget build(BuildContext context) => Positioned(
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
              bottom: Radius.circular(AppBorderRadius.small.value),
            ),
          ),
        ),
      ),
    ),
  );
}
