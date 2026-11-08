part of '../common_widgets_imports.dart';

class ReadingGoalControls extends StatelessWidget {
  const ReadingGoalControls({
    super.key,
    required this.input,
    required this.inputRevision,
    required this.canDecrease,
    required this.canIncrease,
    required this.onInputChanged,
    required this.onDecrease,
    required this.onIncrease,
  });

  final String input;
  final int inputRevision;
  final bool canDecrease;
  final bool canIncrease;
  final ValueChanged<String> onInputChanged;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: AppSpacing.small.value,
    children: [
      ReadingGoalStepButton(
        icon: CupertinoIcons.minus,
        tooltip: AppStrings.decreaseReadingGoal,
        enabled: canDecrease,
        onPressed: onDecrease,
      ),
      ReadingGoalNumberField(
        input: input,
        inputRevision: inputRevision,
        onChanged: onInputChanged,
      ),
      ReadingGoalStepButton(
        icon: CupertinoIcons.plus,
        tooltip: AppStrings.increaseReadingGoal,
        enabled: canIncrease,
        onPressed: onIncrease,
      ),
    ],
  );
}
