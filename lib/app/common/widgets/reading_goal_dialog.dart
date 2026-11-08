import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/models/custom_text_model.dart';
import '../../../core/widgets/custom_text.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../constants/app_strings.dart';
import 'app_dialog_actions.dart';
import 'app_dialog_shell.dart';
import 'custom_header.dart';
import 'reading_goal_editor.dart';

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
              title: AppStrings.profileReadingGoalDialogTitle,
              subtitle: AppStrings.onboardingReadingGoalDescription,
            ),
            SizedBox(height: AppSpacing.medium.value),
            ReadingGoalEditor(
              input: state.goalInput,
              inputRevision: state.goalInputRevision,
              goal: state.annualGoalDraft,
              isValid: cubit.isGoalInputValid,
              canDecrease: cubit.canDecreaseAnnualGoalDraft,
              canIncrease: cubit.canIncreaseAnnualGoalDraft,
              onInputChanged: cubit.updateAnnualGoalInput,
              onGoalSelected: cubit.selectAnnualGoalDraft,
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
