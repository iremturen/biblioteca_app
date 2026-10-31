import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/preferences_service.dart';
import '../../../../../core/constants/reading_goal_constants.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._preferencesService)
    : super(
        OnboardingInitial(
          annualReadingGoal: _preferencesService.annualReadingGoal,
          annualReadingGoalInput: '${_preferencesService.annualReadingGoal}',
        ),
      );

  final PreferencesService _preferencesService;

  Future<void> checkOnboardingStatus() async {
    emit(
      OnboardingLoading(
        annualReadingGoal: state.annualReadingGoal,
        annualReadingGoalInput: state.annualReadingGoalInput,
        annualGoalInputRevision: state.annualGoalInputRevision,
      ),
    );

    try {
      if (_preferencesService.onboardingCompleted) {
        emit(
          OnboardingCompleted(
            annualReadingGoal: state.annualReadingGoal,
            annualReadingGoalInput: state.annualReadingGoalInput,
            annualGoalInputRevision: state.annualGoalInputRevision,
          ),
        );
      } else {
        emit(
          OnboardingRequired(
            annualReadingGoal: _preferencesService.annualReadingGoal,
            annualReadingGoalInput: '${_preferencesService.annualReadingGoal}',
          ),
        );
      }
    } catch (error) {
      emit(
        OnboardingError(
          error,
          annualReadingGoal: state.annualReadingGoal,
          annualReadingGoalInput: state.annualReadingGoalInput,
          annualGoalInputRevision: state.annualGoalInputRevision,
        ),
      );
    }
  }

  Future<void> chooseAnnualReadingGoal(int value) async {
    final goal = value
        .clamp(
          ReadingGoalConstants.minimumAnnualBookGoal,
          ReadingGoalConstants.maximumAnnualBookGoal,
        )
        .toInt();
    emit(
      OnboardingRequired(
        annualReadingGoal: goal,
        annualReadingGoalInput: '$goal',
        annualGoalInputRevision: state.annualGoalInputRevision + 1,
      ),
    );
    try {
      await _preferencesService.setAnnualReadingGoal(goal);
    } catch (error) {
      if (!isClosed) {
        emit(
          OnboardingError(
            error,
            annualReadingGoal: goal,
            annualReadingGoalInput: '$goal',
            annualGoalInputRevision: state.annualGoalInputRevision,
          ),
        );
      }
    }
  }

  Future<void> updateAnnualReadingGoalInput(String input) async {
    final value = int.tryParse(input);
    final isValid =
        value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
    emit(
      OnboardingRequired(
        annualReadingGoal: isValid ? value : state.annualReadingGoal,
        annualReadingGoalInput: input,
        annualGoalInputRevision: state.annualGoalInputRevision,
      ),
    );
    if (!isValid) return;

    try {
      await _preferencesService.setAnnualReadingGoal(value);
    } catch (error) {
      if (!isClosed) {
        emit(
          OnboardingError(
            error,
            annualReadingGoal: value,
            annualReadingGoalInput: input,
            annualGoalInputRevision: state.annualGoalInputRevision,
          ),
        );
      }
    }
  }

  Future<void> getStarted() async {
    final goal = int.tryParse(state.annualReadingGoalInput);
    if (!state.hasValidAnnualGoalInput || goal == null) return;
    emit(
      OnboardingLoading(
        annualReadingGoal: goal,
        annualReadingGoalInput: '$goal',
        annualGoalInputRevision: state.annualGoalInputRevision,
      ),
    );

    try {
      await _preferencesService.setAnnualReadingGoal(goal);
      await _preferencesService.setOnboardingCompleted(true);
      emit(
        OnboardingCompleted(
          annualReadingGoal: goal,
          annualReadingGoalInput: '$goal',
          annualGoalInputRevision: state.annualGoalInputRevision,
        ),
      );
    } catch (error) {
      emit(
        OnboardingError(
          error,
          annualReadingGoal: goal,
          annualReadingGoalInput: '$goal',
          annualGoalInputRevision: state.annualGoalInputRevision,
        ),
      );
    }
  }
}
