import 'package:biblioteca/app/common/constants/app_sizes.dart';
import 'package:biblioteca/app/common/constants/app_strings.dart';
import 'package:biblioteca/app/features/library/domain/models/library_book.dart';
import 'package:biblioteca/app/features/library/presentation/cubit/library_state.dart';

enum HomeCurrentlyReadingView { loading, failure, empty, books }

enum HomeGoalMilestone { none, halfway, reached }

typedef HomeGoalValues = ({int goal, int booksCompleted});

extension HomeLibraryPresentation on LibraryState {
  List<LibraryBook> get homeCurrentlyReadingBooks => currentlyReadingBooks
      .take(AppSizes.homeCurrentlyReadingBookLimit)
      .toList(growable: false);

  HomeCurrentlyReadingView get homeCurrentlyReadingView => switch ((
    status,
    books.isEmpty,
    homeCurrentlyReadingBooks.isEmpty,
  )) {
    (LibraryLoadStatus.loading, true, _) => HomeCurrentlyReadingView.loading,
    (LibraryLoadStatus.failure, _, true) => HomeCurrentlyReadingView.failure,
    (_, _, true) => HomeCurrentlyReadingView.empty,
    _ => HomeCurrentlyReadingView.books,
  };

  String get homeCurrentlyReadingError =>
      errorMessage ?? AppStrings.libraryLoadFailed;
}

extension HomeGoalPresentation on HomeGoalValues {
  int get safeGoal => goal > 0 ? goal : 1;
  double get progress => (booksCompleted / safeGoal).clamp(0.0, 1.0);
  int get percent => (booksCompleted * 100 / safeGoal).floor().clamp(0, 100);
  bool get hasReachedGoal => booksCompleted >= safeGoal;

  HomeGoalMilestone get milestone => hasReachedGoal
      ? HomeGoalMilestone.reached
      : progress >= 0.5
      ? HomeGoalMilestone.halfway
      : HomeGoalMilestone.none;

  String get cardSubtitle => hasReachedGoal
      ? AppStrings.homeReadingGoalReached
      : AppStrings.homeReadingGoalHeadline;

  String get milestoneText => switch (milestone) {
    HomeGoalMilestone.none => '',
    HomeGoalMilestone.halfway => AppStrings.homeReadingGoalHalfway,
    HomeGoalMilestone.reached => AppStrings.homeReadingGoalReached,
  };
}
