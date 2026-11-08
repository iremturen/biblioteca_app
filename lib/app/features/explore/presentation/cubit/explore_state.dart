import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/constants/explore_search_config.dart';
import '../../domain/models/trending_period.dart';
import '../../../../common/domain/models/book_summary.dart';

part 'explore_state.freezed.dart';

enum ExploreStatus { initial, loading, success, empty, failure }

enum ExploreSearchStatus { idle, waiting, loading, success, empty, failure }

enum ExploreCategoryBooksStatus { initial, loading, success, empty, failure }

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
