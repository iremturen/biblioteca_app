part of '../common_widgets_imports.dart';

/// Okuma hedefi kartındaki kitap illüstrasyonunu çizer.
class GoalBookIllustration extends StatelessWidget {
  const GoalBookIllustration({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: AppSizes.readingGoalBookWidth + AppSpacing.medium.value,
    height: AppSizes.readingGoalBookHeight,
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
                width: AppSizes.readingGoalBookWidth - AppSpacing.small.value,
                height:
                    AppSizes.readingGoalBookHeight - AppSpacing.compact.value,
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
        const GoalBookCover(),
      ],
    ),
  );
}
