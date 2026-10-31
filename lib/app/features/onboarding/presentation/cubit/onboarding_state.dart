import '../../../../../core/constants/reading_goal_constants.dart';

abstract class OnboardingState {
  const OnboardingState({
    this.annualReadingGoal = ReadingGoalConstants.defaultAnnualBookGoal,
    this.annualReadingGoalInput =
        '${ReadingGoalConstants.defaultAnnualBookGoal}',
    this.annualGoalInputRevision = 0,
  });

  final int annualReadingGoal;
  final String annualReadingGoalInput;
  final int annualGoalInputRevision;

  bool get hasValidAnnualGoalInput {
    final value = int.tryParse(annualReadingGoalInput);
    return value != null &&
        value >= ReadingGoalConstants.minimumAnnualBookGoal &&
        value <= ReadingGoalConstants.maximumAnnualBookGoal;
  }
}

class OnboardingInitial extends OnboardingState {
  const OnboardingInitial({
    super.annualReadingGoal,
    super.annualReadingGoalInput,
    super.annualGoalInputRevision,
  });
}

class OnboardingLoading extends OnboardingState {
  const OnboardingLoading({
    super.annualReadingGoal,
    super.annualReadingGoalInput,
    super.annualGoalInputRevision,
  });
}

class OnboardingRequired extends OnboardingState {
  const OnboardingRequired({
    super.annualReadingGoal,
    super.annualReadingGoalInput,
    super.annualGoalInputRevision,
  });
}

class OnboardingCompleted extends OnboardingState {
  const OnboardingCompleted({
    super.annualReadingGoal,
    super.annualReadingGoalInput,
    super.annualGoalInputRevision,
  });
}

class OnboardingError extends OnboardingState {
  OnboardingError(
    this.error, {
    super.annualReadingGoal,
    super.annualReadingGoalInput,
    super.annualGoalInputRevision,
  });

  final Object error;
}
