import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import 'package:biblioteca/app/features/profile/domain/constants/reading_goal_constants.dart';

part 'onboarding_state.freezed.dart';

const _defaultGoalInput = '${ReadingGoalConstants.defaultAnnualBookGoal}';

/// Onboarding ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class OnboardingState with _$OnboardingState {
  const OnboardingState._();

  const factory OnboardingState.initial({
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualReadingGoal,
    @Default(_defaultGoalInput) String annualReadingGoalInput,
    @Default(0) int annualGoalInputRevision,
  }) = OnboardingInitial;

  const factory OnboardingState.loading({
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualReadingGoal,
    @Default(_defaultGoalInput) String annualReadingGoalInput,
    @Default(0) int annualGoalInputRevision,
  }) = OnboardingLoading;

  const factory OnboardingState.required({
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualReadingGoal,
    @Default(_defaultGoalInput) String annualReadingGoalInput,
    @Default(0) int annualGoalInputRevision,
  }) = OnboardingRequired;

  const factory OnboardingState.completed({
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualReadingGoal,
    @Default(_defaultGoalInput) String annualReadingGoalInput,
    @Default(0) int annualGoalInputRevision,
  }) = OnboardingCompleted;

  const factory OnboardingState.error(
    Object error, {
    @Default(ReadingGoalConstants.defaultAnnualBookGoal) int annualReadingGoal,
    @Default(_defaultGoalInput) String annualReadingGoalInput,
    @Default(0) int annualGoalInputRevision,
  }) = OnboardingError;

  bool get hasValidAnnualGoalInput {
    final value = int.tryParse(annualReadingGoalInput);
    return value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
  }

  bool get isLoading => this is OnboardingLoading;
  bool get isCompleted => this is OnboardingCompleted;
  bool get canContinue => hasValidAnnualGoalInput && !isLoading;

  void notifyCompletion(VoidCallback callback) {
    if (isCompleted) callback();
  }
}
