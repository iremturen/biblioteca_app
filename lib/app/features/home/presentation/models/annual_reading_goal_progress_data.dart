part of '../home_presentation_imports.dart';

enum AnnualReadingGoalHeadlineView { reached, inProgress }

enum AnnualReadingGoalMilestoneView { hidden, halfway, reached }

class AnnualReadingGoalProgressData {
  const AnnualReadingGoalProgressData({
    required this.goal,
    required this.booksCompleted,
    required this.progress,
    required this.percent,
    required this.headlineView,
    required this.milestoneView,
  });

  static const _percentScale = 100;
  static const _minimumProgress = 0.0;
  static const _maximumProgress = 1.0;
  static const _milestoneThreshold = 0.5;

  final int goal;
  final int booksCompleted;
  final double progress;
  final int percent;
  final AnnualReadingGoalHeadlineView headlineView;
  final AnnualReadingGoalMilestoneView milestoneView;

  factory AnnualReadingGoalProgressData.calculate({
    required int goal,
    required int booksCompleted,
  }) {
    final safeGoal = goal > 0
        ? goal
        : ReadingGoalConstants.defaultAnnualBookGoal;
    final progress = (booksCompleted / safeGoal)
        .clamp(_minimumProgress, _maximumProgress)
        .toDouble();
    final hasReachedGoal = booksCompleted >= safeGoal;
    return AnnualReadingGoalProgressData(
      goal: safeGoal,
      booksCompleted: booksCompleted,
      progress: progress,
      percent: (booksCompleted * _percentScale / safeGoal)
          .floor()
          .clamp(_minimumProgress.toInt(), _percentScale)
          .toInt(),
      headlineView: hasReachedGoal
          ? AnnualReadingGoalHeadlineView.reached
          : AnnualReadingGoalHeadlineView.inProgress,
      milestoneView: hasReachedGoal
          ? AnnualReadingGoalMilestoneView.reached
          : progress >= _milestoneThreshold
          ? AnnualReadingGoalMilestoneView.halfway
          : AnnualReadingGoalMilestoneView.hidden,
    );
  }
}
