part of '../onboarding_presentation_imports.dart';

class ReadingGoalSetupFooter extends StatelessWidget {
  const ReadingGoalSetupFooter({
    super.key,
    required this.isLoading,
    required this.onContinue,
  });

  final bool isLoading;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.medium.value,
    children: [
      CustomText(
        model: CustomTextModel(
          text: AppStrings.readingGoalCanChangeLater,
          textAlign: TextAlign.center,
          fontSize: AppFontSize.small.value,
          color: AppColors.warmGray,
        ),
      ),
      CustomButton(
        model: CustomButtonModel(
          text: AppStrings.readingGoalContinue,
          icon: CupertinoIcons.arrow_right,
          height: AppSizes.buttonHeight,
          isExpanded: true,
          isLoading: isLoading,
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          onPressed: isLoading ? null : onContinue,
        ),
      ),
    ],
  );
}
