import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';

import '../../../../../core/errors/result.dart';
import 'package:biblioteca/app/features/onboarding/data/services/onboarding_preferences_service.dart';
import 'package:biblioteca/app/features/profile/data/services/reading_goal_preferences_service.dart';
import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import 'onboarding_state.dart';

/// Onboarding ekranının işlemlerini ve state geçişlerini yönetir.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(
    OnboardingPreferencesService onboardingPreferences,
    ReadingGoalPreferencesService readingGoalPreferences, {
    this.authRepository,
    this.profileRepository,
    bool rememberDeviceGoal = true,
  }) : _onboardingPreferences = onboardingPreferences,
       _readingGoalPreferences = readingGoalPreferences,
       super(
         OnboardingInitial(
           annualReadingGoal: rememberDeviceGoal
               ? readingGoalPreferences.annualReadingGoal
               : ReadingGoalConstants.defaultAnnualBookGoal,
           annualReadingGoalInput: rememberDeviceGoal
               ? '${readingGoalPreferences.annualReadingGoal}'
               : '${ReadingGoalConstants.defaultAnnualBookGoal}',
         ),
       );

  final OnboardingPreferencesService _onboardingPreferences;
  final ReadingGoalPreferencesService _readingGoalPreferences;
  final AuthRepository? authRepository;
  final ProfileRepository? profileRepository;

  bool get isLoading => state is OnboardingLoading;

  bool get hasValidAnnualGoalInput {
    final value = int.tryParse(state.annualReadingGoalInput);
    return value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
  }

  bool get canDecreaseAnnualGoal =>
      state.annualReadingGoal > ReadingGoalConstants.minimumAnnualBookGoal;

  bool get canIncreaseAnnualGoal =>
      state.annualReadingGoal < ReadingGoalConstants.maximumAnnualBookGoal;

  VoidCallback? get continueAction =>
      hasValidAnnualGoalInput && !isLoading ? getStarted : null;

  bool isCompletedState(OnboardingState candidate) =>
      candidate is OnboardingCompleted;

  Future<void> checkOnboardingStatus() async {
    emit(
      OnboardingLoading(
        annualReadingGoal: state.annualReadingGoal,
        annualReadingGoalInput: state.annualReadingGoalInput,
        annualGoalInputRevision: state.annualGoalInputRevision,
      ),
    );

    try {
      if (_onboardingPreferences.onboardingCompleted) {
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
            annualReadingGoal: _readingGoalPreferences.annualReadingGoal,
            annualReadingGoalInput:
                '${_readingGoalPreferences.annualReadingGoal}',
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
      await _readingGoalPreferences.setAnnualReadingGoal(goal);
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

  Future<void> decreaseAnnualReadingGoal() =>
      chooseAnnualReadingGoal(state.annualReadingGoal - 1);

  Future<void> increaseAnnualReadingGoal() =>
      chooseAnnualReadingGoal(state.annualReadingGoal + 1);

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
      await _readingGoalPreferences.setAnnualReadingGoal(value);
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
    if (!hasValidAnnualGoalInput || goal == null) return;
    emit(
      OnboardingLoading(
        annualReadingGoal: goal,
        annualReadingGoalInput: '$goal',
        annualGoalInputRevision: state.annualGoalInputRevision,
      ),
    );

    try {
      await _readingGoalPreferences.setAnnualReadingGoal(goal);
      final user = authRepository?.currentUser;
      final profileRepository = this.profileRepository;
      if (user != null && profileRepository != null) {
        final saved = await profileRepository.updateAnnualReadingGoal(goal);
        if (saved case Error(:final failure)) {
          emit(
            OnboardingError(
              failure,
              annualReadingGoal: goal,
              annualReadingGoalInput: '$goal',
              annualGoalInputRevision: state.annualGoalInputRevision,
            ),
          );
          return;
        }
        await _readingGoalPreferences.setReadingGoalForUser(user.id, goal);
      }
      await _onboardingPreferences.setOnboardingCompleted(true);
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
