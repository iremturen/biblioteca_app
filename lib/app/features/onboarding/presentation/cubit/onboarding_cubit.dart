import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/result.dart';
import '../../../../../core/services/preferences_service.dart';
import '../../../../../core/constants/reading_goal_constants.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(
    PreferencesService preferencesService, {
    AuthRepository? authRepository,
    ProfileRepository? profileRepository,
    bool rememberDeviceGoal = true,
  }) : _preferencesService = preferencesService,
       _authRepository = authRepository,
       _profileRepository = profileRepository,
       super(
         OnboardingInitial(
           annualReadingGoal: rememberDeviceGoal
               ? preferencesService.annualReadingGoal
               : ReadingGoalConstants.defaultAnnualBookGoal,
           annualReadingGoalInput: rememberDeviceGoal
               ? '${preferencesService.annualReadingGoal}'
               : '${ReadingGoalConstants.defaultAnnualBookGoal}',
         ),
       );

  final PreferencesService _preferencesService;
  final AuthRepository? _authRepository;
  final ProfileRepository? _profileRepository;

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
      final user = _authRepository?.currentUser;
      final profileRepository = _profileRepository;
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
        await _preferencesService.setReadingGoalForUser(user.id, goal);
      }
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
