part of '../onboarding_presentation_imports.dart';

class OnboardingReadingGoalCard extends StatelessWidget {
  const OnboardingReadingGoalCard({
    super.key,
    required this.input,
    required this.inputRevision,
    required this.isValid,
    required this.canDecrease,
    required this.canIncrease,
    required this.onInputChanged,
    required this.onDecrease,
    required this.onIncrease,
  });

  final String input;
  final int inputRevision;
  final bool isValid;
  final bool canDecrease;
  final bool canIncrease;
  final ValueChanged<String> onInputChanged;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) => CustomContainer(
    model: CustomContainerModel(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.medium.value,
        AppSpacing.large.value,
        AppSpacing.medium.value,
        AppSpacing.medium.value,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppBorderRadius.extraLarge.value),
        border: Border.all(color: AppColors.borderGray),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: AppOpacity.subtle.value),
            blurRadius: AppSpacing.large.value,
            offset: Offset(0, AppSpacing.compact.value),
          ),
        ],
      ),
      child: ReadingGoalEditor(
        input: input,
        inputRevision: inputRevision,
        isValid: isValid,
        canDecrease: canDecrease,
        canIncrease: canIncrease,
        onInputChanged: onInputChanged,
        onDecrease: onDecrease,
        onIncrease: onIncrease,
      ),
    ),
  );
}
