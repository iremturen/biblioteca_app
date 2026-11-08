import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/constants/app_strings.dart';
import '../../domain/constants/explore_search_config.dart';
import '../../domain/models/trending_period.dart';
import '../../../../common/domain/models/book_summary.dart';

part 'explore_state.freezed.dart';

enum ExploreStatus { initial, loading, success, empty, failure }

enum ExploreSearchStatus { idle, waiting, loading, success, empty, failure }

enum ExploreCategoryBooksStatus { initial, loading, success, empty, failure }

enum ExploreSearchView { idle, loading, empty, failure, success }

enum ExploreSearchListItemView { book, loadingFooter, errorFooter }

enum ExploreTrendingView { loading, success, empty, failure }

enum ExploreCategoryResultsView { loading, empty, failure, noMatches, grid }

enum ExploreCategoryTailView { loading, failure, none }

enum EmptyCategorySearchView { empty, failure, loading }

extension ExplorePresentation on ExploreState {
  int get searchListItemCount =>
      searchBooks.length + (isLoadingMore || loadMoreError ? 1 : 0);

  ExploreSearchListItemView searchListItemView(int index) =>
      index < searchBooks.length
      ? ExploreSearchListItemView.book
      : isLoadingMore
      ? ExploreSearchListItemView.loadingFooter
      : ExploreSearchListItemView.errorFooter;

  BookSummary? searchBookAt(int index) => searchBooks.elementAtOrNull(index);

  ExploreSearchView get searchView => switch (searchStatus) {
    ExploreSearchStatus.idle => ExploreSearchView.idle,
    ExploreSearchStatus.waiting ||
    ExploreSearchStatus.loading => ExploreSearchView.loading,
    ExploreSearchStatus.empty => ExploreSearchView.empty,
    ExploreSearchStatus.failure => ExploreSearchView.failure,
    ExploreSearchStatus.success => ExploreSearchView.success,
  };

  ExploreTrendingView get trendingView => switch (status) {
    ExploreStatus.initial ||
    ExploreStatus.loading => ExploreTrendingView.loading,
    ExploreStatus.success => ExploreTrendingView.success,
    ExploreStatus.empty => ExploreTrendingView.empty,
    ExploreStatus.failure => ExploreTrendingView.failure,
  };

  String get trendingTitle => switch (trendingPeriod) {
    TrendingPeriod.trend => AppStrings.exploreTrendingTitle,
    TrendingPeriod.daily => AppStrings.exploreTrendingDailyTitle,
    TrendingPeriod.monthly => AppStrings.exploreTrendingMonthlyTitle,
    TrendingPeriod.yearly => AppStrings.exploreTrendingYearlyTitle,
  };

  String trendingFilterLabel(TrendingPeriod period) => switch (period) {
    TrendingPeriod.trend => AppStrings.exploreTrendingFilterTrend,
    TrendingPeriod.daily => AppStrings.exploreTrendingFilterDaily,
    TrendingPeriod.monthly => AppStrings.exploreTrendingFilterMonthly,
    TrendingPeriod.yearly => AppStrings.exploreTrendingFilterYearly,
  };

  List<BookSummary> filteredCategoryBooks(String query) {
    final normalizedQuery = query.toLowerCase();
    return categoryBooks
        .where(
          (book) =>
              normalizedQuery.isEmpty ||
              book.title.toLowerCase().contains(normalizedQuery) ||
              book.authorNames.any(
                (author) => author.toLowerCase().contains(normalizedQuery),
              ),
        )
        .toList(growable: false);
  }

  ExploreCategoryResultsView categoryResultsView(String query) => switch ((
    categoryBooksStatus,
    filteredCategoryBooks(query).isEmpty,
    query.isEmpty,
  )) {
    (ExploreCategoryBooksStatus.initial, _, _) ||
    (
      ExploreCategoryBooksStatus.loading,
      _,
      _,
    ) => ExploreCategoryResultsView.loading,
    (ExploreCategoryBooksStatus.failure, _, _) =>
      ExploreCategoryResultsView.failure,
    (ExploreCategoryBooksStatus.empty, _, _) =>
      ExploreCategoryResultsView.empty,
    (ExploreCategoryBooksStatus.success, true, _) =>
      ExploreCategoryResultsView.noMatches,
    _ => ExploreCategoryResultsView.grid,
  };

  ExploreCategoryTailView get categoryTailView =>
      switch ((isLoadingMoreCategoryBooks, categoryBooksLoadMoreError)) {
        (true, _) => ExploreCategoryTailView.loading,
        (false, true) => ExploreCategoryTailView.failure,
        _ => ExploreCategoryTailView.none,
      };

  EmptyCategorySearchView emptyCategorySearchView(String query) => switch ((
    query.isEmpty,
    hasReachedCategoryBooksEnd,
    categoryBooksLoadMoreError,
  )) {
    (true, _, _) || (_, true, _) => EmptyCategorySearchView.empty,
    (_, _, true) => EmptyCategorySearchView.failure,
    _ => EmptyCategorySearchView.loading,
  };
}

/// Keşif ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class ExploreState with _$ExploreState {
  const factory ExploreState({
    @Default(ExploreStatus.initial) ExploreStatus status,
    @Default(TrendingPeriod.trend) TrendingPeriod trendingPeriod,
    String? errorMessage,
    @Default([]) List<BookSummary> trendingBooks,
    @Default('') String searchQuery,
    @Default(false) bool searchHasFocus,
    @Default(false) bool searchHasText,
    @Default(ExploreSearchStatus.idle) ExploreSearchStatus searchStatus,
    String? searchErrorMessage,
    @Default([]) List<BookSummary> searchBooks,
    @Default(ExploreSearchConfig.initialPage) int searchPage,
    @Default(ExploreSearchConfig.emptyTotalCount) int totalSearchResults,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasReachedSearchEnd,
    @Default(false) bool loadMoreError,
    @Default(ExploreCategoryBooksStatus.initial)
    ExploreCategoryBooksStatus categoryBooksStatus,
    @Default([]) List<BookSummary> categoryBooks,
    String? categoryBooksErrorMessage,
    @Default(0) int categoryNextOffset,
    @Default(false) bool isLoadingMoreCategoryBooks,
    @Default(false) bool hasReachedCategoryBooksEnd,
    @Default(false) bool categoryBooksLoadMoreError,
    @Default('') String categorySearchQuery,
  }) = _ExploreState;
}
