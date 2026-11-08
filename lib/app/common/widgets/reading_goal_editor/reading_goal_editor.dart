part of '../common_widgets_imports.dart';

/// Yıllık okuma hedefinin görsel düzenleyicisini oluşturur.
class ReadingGoalEditor extends StatelessWidget {
  const ReadingGoalEditor({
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
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.medium.value,
    children: [
      const GoalBookIllustration(),
      CustomText(
        model: CustomTextModel(
          text: AppStrings.readingGoalCardLabel,
          fontSize: AppFontSize.small.value,
          fontWeight: AppFontWeight.bold.value,
          color: AppColors.warmGray,
        ),
      ),
      ReadingGoalControls(
        input: input,
        inputRevision: inputRevision,
        canDecrease: canDecrease,
        canIncrease: canIncrease,
        onInputChanged: onInputChanged,
        onDecrease: onDecrease,
        onIncrease: onIncrease,
      ),
      CustomText(
        model: CustomTextModel(
          text: AppStrings.onboardingReadingGoalBooks,
          fontSize: AppFontSize.medium.value,
          color: AppColors.warmGray,
        ),
      ),
      ReadingGoalValidationMessage(isValid: isValid),
    ],
  );
}

class ReadingGoalValidationMessage extends StatelessWidget {
  const ReadingGoalValidationMessage({super.key, required this.isValid});

  final bool isValid;

  @override
  Widget build(BuildContext context) => <bool, Widget>{
    true: const SizedBox.shrink(),
    false: Padding(
      padding: EdgeInsets.only(top: AppSpacing.small.value),
      child: CustomText(
        model: CustomTextModel(
          text: AppStrings.readingGoalInvalid,
          textAlign: TextAlign.center,
          fontSize: AppFontSize.small.value,
          color: AppColors.terracotta,
        ),
      ),
    ),
  }[isValid]!;
}
