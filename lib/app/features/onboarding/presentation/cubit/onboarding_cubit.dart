import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/preferences_service.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._preferencesService) : super(OnboardingInitial());

  final PreferencesService _preferencesService;

  Future<void> checkOnboardingStatus() async {
    emit(OnboardingLoading());

    try {
      if (_preferencesService.onboardingCompleted) {
        emit(OnboardingCompleted());
      } else {
        emit(OnboardingRequired());
      }
    } catch (error) {
      emit(OnboardingError(error));
    }
  }

  Future<void> getStarted() async {
    emit(OnboardingLoading());

    try {
      await _preferencesService.setOnboardingCompleted(true);
      emit(OnboardingCompleted());
    } catch (error) {
      emit(OnboardingError(error));
    }
  }
}
