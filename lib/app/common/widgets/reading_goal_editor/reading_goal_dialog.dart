part of '../common_widgets_imports.dart';

/// Okuma hedefi düzenleme akışını diyalog içinde gösterir.
class ReadingGoalDialog extends StatelessWidget {
  const ReadingGoalDialog._();

  static Future<int?> show(
    BuildContext context, {
    required ProfileCubit cubit,
  }) {
    return showDialog<int>(
      context: context,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const ReadingGoalDialog._()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();
        return AppDialogShell(
          children: [
            const CustomHeader(
              model: CustomHeaderModel(
                title: AppStrings.profileReadingGoalDialogTitle,
                subtitle: AppStrings.onboardingReadingGoalDescription,
              ),
            ),
            SizedBox(height: AppSpacing.medium.value),
            ReadingGoalEditor(
              input: state.goalInput,
              inputRevision: state.goalInputRevision,
              isValid: cubit.isGoalInputValid,
              canDecrease: cubit.canDecreaseAnnualGoalDraft,
              canIncrease: cubit.canIncreaseAnnualGoalDraft,
              onInputChanged: cubit.updateAnnualGoalInput,
              onDecrease: cubit.decreaseAnnualGoalDraft,
              onIncrease: cubit.increaseAnnualGoalDraft,
            ),
            SizedBox(height: AppSpacing.medium.value),
            AppDialogActions(
              cancelLabel: AppStrings.libraryProgressCancel,
              confirmContent: const CustomText(
                model: CustomTextModel(text: AppStrings.profileSave),
              ),
              onCancel: () => Navigator.of(context).pop(),
              onConfirm: cubit.annualGoalConfirmAction(
                () => Navigator.of(context).pop(state.annualGoalDraft),
              ),
            ),
          ],
        );
      },
    );
  }
}
