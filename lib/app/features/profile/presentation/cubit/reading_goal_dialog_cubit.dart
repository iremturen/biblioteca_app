import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';

/// Profil ekranında gösterilecek verileri ve durumları taşır.
class ReadingGoalDialogState {
  const ReadingGoalDialogState({
    required this.goal,
    required this.input,
    this.inputRevision = 0,
  });

  final int goal;
  final String input;
  final int inputRevision;

  bool get isValid {
    final value = int.tryParse(input);
    return value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
  }
}

/// Profil ekranının işlemlerini ve state geçişlerini yönetir.
class ReadingGoalDialogCubit extends Cubit<ReadingGoalDialogState> {
  ReadingGoalDialogCubit(int goal)
    : super(ReadingGoalDialogState(goal: goal, input: '$goal'));

  void selectGoal(int value) {
    final goal = value
        .clamp(
          ReadingGoalConstants.minimumAnnualBookGoal,
          ReadingGoalConstants.maximumAnnualBookGoal,
        )
        .toInt();
    emit(
      ReadingGoalDialogState(
        goal: goal,
        input: '$goal',
        inputRevision: state.inputRevision + 1,
      ),
    );
  }

  void updateInput(String input) {
    final value = int.tryParse(input);
    final isValid =
        value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
    emit(
      ReadingGoalDialogState(
        goal: isValid ? value : state.goal,
        input: input,
        inputRevision: state.inputRevision,
      ),
    );
  }
}
