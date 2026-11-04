import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_spacing.dart';
import '../constants/app_strings.dart';
import '../../features/profile/presentation/cubit/reading_goal_dialog_cubit.dart';
import 'app_dialog_actions.dart';
import 'app_dialog_shell.dart';
import 'custom_header.dart';
import 'reading_goal_editor.dart';

/// Okuma hedefi düzenleme akışını diyalog içinde gösterir.
class ReadingGoalDialog extends StatelessWidget {
  const ReadingGoalDialog._();

  static Future<int?> show(BuildContext context, {required int goal}) {
    return showDialog<int>(
      context: context,
      builder: (_) => BlocProvider(
        create: (_) => ReadingGoalDialogCubit(goal),
        child: const ReadingGoalDialog._(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadingGoalDialogCubit, ReadingGoalDialogState>(
      builder: (context, state) {
        final cubit = context.read<ReadingGoalDialogCubit>();
        return AppDialogShell(
          children: [
            const CustomHeader(
              title: AppStrings.profileReadingGoalDialogTitle,
              subtitle: AppStrings.onboardingReadingGoalDescription,
            ),
            SizedBox(height: AppSpacing.medium.value),
            ReadingGoalEditor(
              input: state.input,
              inputRevision: state.inputRevision,
              goal: state.goal,
              isValid: state.isValid,
              decorated: false,
              onInputChanged: cubit.updateInput,
              onGoalSelected: cubit.selectGoal,
            ),
            SizedBox(height: AppSpacing.medium.value),
            AppDialogActions(
              cancelLabel: AppStrings.libraryProgressCancel,
              confirmLabel: AppStrings.profileSave,
              confirmEnabled: state.isValid,
              onCancel: () => Navigator.of(context).pop(),
              onConfirm: () => Navigator.of(context).pop(state.goal),
            ),
          ],
        );
      },
    );
  }
}
