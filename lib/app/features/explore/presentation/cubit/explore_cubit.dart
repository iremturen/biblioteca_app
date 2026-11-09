import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_font_size.dart';
import '../../../../common/constants/app_sizes.dart';
import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../../core/constants/device_size_constants.dart';
import '../../domain/constants/explore_search_config.dart';
import '../../domain/models/book_search_page.dart';
import '../../domain/models/trending_period.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/models/book_card_presentation.dart';
import '../../domain/repositories/explore_repository.dart';
import 'package:biblioteca/app/features/explore/presentation/explore_presentation_imports.dart';
import 'explore_state.dart';

export 'explore_state.dart';

enum ExploreMainContentView { discovery, search }

enum ExploreSearchRowView { book, loading, retry }

enum ExploreCategoryFooterView { none, loading, retry }

enum EmptyCategorySearchView { empty, loading, failure }

/// Keşif ekranının işlemlerini ve state geçişlerini yönetir.
class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._repository) : super(const ExploreState()) {
    searchFocusNode.addListener(_onSearchFocusChanged);
  }

  static const _preloadOrder = [
    TrendingPeriod.yearly,
    TrendingPeriod.monthly,
    TrendingPeriod.trend,
    TrendingPeriod.daily,
  ];

  final ExploreRepository _repository;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  final ScrollController searchResultsScrollController = ScrollController();
  final Map<TrendingPeriod, List<BookSummary>> _shelves = {};
  final Map<TrendingPeriod, Future<void>> _inFlight = {};
  final Map<TrendingPeriod, int> _trendingGeneration = {};
  Timer? _searchDebounce;
  int _searchGeneration = ExploreSearchConfig.initialGeneration;
  int _categoryBooksGeneration = ExploreSearchConfig.initialGeneration;
  bool _preloadStarted = false;
  List<String> _activeCategorySubjectKeys = const [];

  void _onSearchFocusChanged() {
    final hasFocus = searchFocusNode.hasFocus;
    if (state.searchHasFocus == hasFocus) return;
    emit(state.copyWith(searchHasFocus: hasFocus));
  }

  void clearSearch() {
    searchController.clear();
    onSearchChanged('');
  }

  void clearCategorySearch() {
    searchController.clear();
    onCategorySearchChanged('');
  }

  ExploreMainContentView get mainContentView => state.searchQuery.isNotEmpty
      ? ExploreMainContentView.search
      : ExploreMainContentView.discovery;

  bool get hasSearchResultsFooter => state.isLoadingMore || state.loadMoreError;

  ExploreSearchRowView searchResultRowView(int index) {
    if (index < state.searchBooks.length) return ExploreSearchRowView.book;
    return state.isLoadingMore
        ? ExploreSearchRowView.loading
        : ExploreSearchRowView.retry;
  }

  ExploreCategoryFooterView get categoryFooterView =>
      state.isLoadingMoreCategoryBooks
      ? ExploreCategoryFooterView.loading
      : state.categoryBooksLoadMoreError
      ? ExploreCategoryFooterView.retry
      : ExploreCategoryFooterView.none;

  EmptyCategorySearchView get emptyCategorySearchView =>
      state.categoryBooksLoadMoreError
      ? EmptyCategorySearchView.failure
      : state.isLoadingMoreCategoryBooks
      ? EmptyCategorySearchView.loading
      : EmptyCategorySearchView.empty;

  int categoryBooksColumnCount(double availableWidth) =>
      availableWidth >= DeviceSizeConstants.wideLayoutBreakpoint
      ? ExploreLayoutConstants.wideGridColumnCount
      : availableWidth >= DeviceSizeConstants.tabletWidthBreakpoint
      ? ExploreLayoutConstants.tabletGridColumnCount
      : ExploreLayoutConstants.phoneGridColumnCount;

  BookCardPresentation bookGridCardPresentation(
    BookSummary book, {
    bool firstAuthorOnly = false,
    bool includeYear = false,
  }) {
    final authorNames = book.authorNames;
    final author = authorNames.isEmpty
        ? AppStrings.exploreUnknownAuthor
        : firstAuthorOnly
        ? authorNames.first
        : authorNames.join(', ');
    return BookCardPresentation(
      details: [
        BookCardDetail(
          text: author,
          fontSize: AppFontSize.tiny.value,
          maxLines: 1,
        ),
        if (includeYear && book.firstPublishYear != null)
          BookCardDetail(
            text: '${book.firstPublishYear}',
            fontSize: AppFontSize.tiny.value,
            maxLines: 1,
          ),
      ],
    );
  }

  BookCardPresentation bookListCardPresentation(BookSummary book) {
    final author = book.authorNames.isEmpty
        ? AppStrings.exploreUnknownAuthor
        : book.authorNames.join(', ');
    return BookCardPresentation(
      details: [
        BookCardDetail(
          text: author,
          fontSize: AppFontSize.small.value,
          maxLines: AppSizes.bookListAuthorMaxLines,
        ),
        if (book.firstPublishYear case final year?)
          BookCardDetail(
            text: '$year',
            fontSize: AppFontSize.tiny.value,
            maxLines: 1,
          ),
      ],
    );
  }

  int categoryColumnCount({
    required double crossAxisExtent,
    required double viewportWidth,
  }) => switch ((
    crossAxisExtent >= DeviceSizeConstants.wideLayoutBreakpoint,
    crossAxisExtent >= DeviceSizeConstants.tabletWidthBreakpoint,
    viewportWidth < DeviceSizeConstants.compactWidthBreakpoint,
  )) {
    (true, _, _) => ExploreLayoutConstants.wideGridColumnCount,
    (_, true, _) => ExploreLayoutConstants.tabletGridColumnCount,
    (_, _, true) => ExploreLayoutConstants.compactGridColumnCount,
    _ => ExploreLayoutConstants.phoneGridColumnCount,
  };

  int get trendingViewIndex => switch (state.status) {
    ExploreStatus.initial || ExploreStatus.loading => 0,
    ExploreStatus.success => 1,
    ExploreStatus.empty => 2,
    ExploreStatus.failure => 3,
  };

  int get searchViewIndex => switch (state.searchStatus) {
    ExploreSearchStatus.idle => 0,
    ExploreSearchStatus.waiting || ExploreSearchStatus.loading => 1,
    ExploreSearchStatus.empty => 2,
    ExploreSearchStatus.failure => 3,
    ExploreSearchStatus.success => 4,
  };

  int categoryBooksViewIndex(List<BookSummary> books) =>
      switch (state.categoryBooksStatus) {
        ExploreCategoryBooksStatus.initial ||
        ExploreCategoryBooksStatus.loading => 0,
        ExploreCategoryBooksStatus.success => books.isEmpty ? 2 : 1,
        ExploreCategoryBooksStatus.empty => 3,
        ExploreCategoryBooksStatus.failure => 4,
      };

  List<BookSummary> filterCategoryBooks(String query) {
    final normalizedQuery = query.toLowerCase();
    return state.categoryBooks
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

  void onCategorySearchChanged(String query) {
    final normalizedQuery = query.trim();
    emit(
      state.copyWith(
        categorySearchQuery: normalizedQuery,
        searchHasText: query.isNotEmpty,
      ),
    );
    _loadCategoryPagesUntilSearchMatch(normalizedQuery);
  }

  void _loadCategoryPagesUntilSearchMatch(String query) {
    if (query.isEmpty ||
        state.categoryBooksStatus != ExploreCategoryBooksStatus.success ||
        state.isLoadingMoreCategoryBooks ||
        state.categoryBooksLoadMoreError ||
        state.hasReachedCategoryBooksEnd ||
        filterCategoryBooks(query).isNotEmpty) {
      return;
    }
    loadNextCategoryBooks(_activeCategorySubjectKeys);
  }

  bool onSearchResultsScroll(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification &&
        notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter <
            AppSizes.exploreSearchPaginationThreshold) {
      loadNextSearchPage();
    }
    return false;
  }

  bool onCategoryBooksScroll(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification &&
        notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter <
            AppSizes.exploreSearchPaginationThreshold) {
      loadNextCategoryBooks(_activeCategorySubjectKeys);
    }
    return false;
  }

  void scrollSearchResultsToTop() {
    if (!searchResultsScrollController.hasClients) return;
    searchResultsScrollController.animateTo(
      0,
      duration: const Duration(
        milliseconds: AppSizes.scrollToTopAnimationMilliseconds,
      ),
      curve: Curves.easeOutCubic,
    );
  }

  String trendingTitle(TrendingPeriod period) => {
    TrendingPeriod.trend: AppStrings.exploreTrendingTitle,
    TrendingPeriod.daily: AppStrings.exploreTrendingDailyTitle,
    TrendingPeriod.monthly: AppStrings.exploreTrendingMonthlyTitle,
    TrendingPeriod.yearly: AppStrings.exploreTrendingYearlyTitle,
  }[period]!;

  String trendingFilterLabel(TrendingPeriod period) => {
    TrendingPeriod.trend: AppStrings.exploreTrendingFilterTrend,
    TrendingPeriod.daily: AppStrings.exploreTrendingFilterDaily,
    TrendingPeriod.monthly: AppStrings.exploreTrendingFilterMonthly,
    TrendingPeriod.yearly: AppStrings.exploreTrendingFilterYearly,
  }[period]!;

  Future<void> load() async {
    if (isClosed) return;
    if (_preloadStarted) {
      if (state.status == ExploreStatus.loading) return;
      _showLoading(state.trendingPeriod, keepBooks: true);
      await _ensureLoaded(state.trendingPeriod);
      return;
    }
    _preloadStarted = true;
    _showLoading(state.trendingPeriod, keepBooks: true);
    for (final period in _preloadOrder) {
      _ensureLoaded(period);
    }
    await _inFlight[state.trendingPeriod];
  }

  Future<void> selectTrendingPeriod(TrendingPeriod period) async {
    if (isClosed || period == state.trendingPeriod) return;
    if (_shelves.containsKey(period)) {
      _showShelf(period);
      return;
    }
    _showLoading(period, keepBooks: false);
    if (_shelves.containsKey(period)) {
      _showShelf(period);
      return;
    }
    final pending = _inFlight[period];
    if (pending != null) {
      await pending;
    } else {
      await _ensureLoaded(period);
    }
    if (isClosed || state.trendingPeriod != period) return;
    if (state.status == ExploreStatus.loading && _shelves.containsKey(period)) {
      _showShelf(period);
    }
  }

  Future<void> _ensureLoaded(TrendingPeriod period) {
    final pending = _inFlight[period];
    if (pending != null) return pending;
    final future = _loadTrending(period);
    _inFlight[period] = future;
    return future.whenComplete(() {
      if (identical(_inFlight[period], future)) _inFlight.remove(period);
    });
  }

  Future<void> _loadTrending(TrendingPeriod period) async {
    final generation = (_trendingGeneration[period] ?? 0) + 1;
    _trendingGeneration[period] = generation;
    var showedStale = false;
    final result = await _repository.loadTrendingBooks(
      period,
      onStale: (books) {
        if (!_isCurrent(period, generation)) return;
        showedStale = true;
        _shelves[period] = books;
        _showShelfIfSelected(period);
      },
    );
    if (!_isCurrent(period, generation)) return;
    switch (result) {
      case Success(value: final books):
        _shelves[period] = books;
        _showShelfIfSelected(period);
      case Error(failure: final failure):
        if (showedStale || state.trendingPeriod != period) return;
        emit(
          state.copyWith(
            status: ExploreStatus.failure,
            trendingPeriod: period,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  bool _isCurrent(TrendingPeriod period, int generation) =>
      !isClosed && _trendingGeneration[period] == generation;

  void _showLoading(TrendingPeriod period, {required bool keepBooks}) {
    emit(
      state.copyWith(
        trendingPeriod: period,
        status: ExploreStatus.loading,
        trendingBooks: keepBooks ? state.trendingBooks : const [],
        errorMessage: null,
      ),
    );
  }

  void _showShelfIfSelected(TrendingPeriod period) {
    if (state.trendingPeriod != period) return;
    _showShelf(period);
  }

  void _showShelf(TrendingPeriod period) {
    final books = _shelves[period];
    if (books == null || isClosed) return;
    emit(
      state.copyWith(
        trendingPeriod: period,
        status: books.isEmpty ? ExploreStatus.empty : ExploreStatus.success,
        trendingBooks: books,
        errorMessage: null,
      ),
    );
  }

  void onSearchChanged(String rawQuery) {
    final query = rawQuery.trim();
    if (query == state.searchQuery) {
      if (state.searchHasText != rawQuery.isNotEmpty) {
        emit(state.copyWith(searchHasText: rawQuery.isNotEmpty));
      }
      return;
    }

    _searchDebounce?.cancel();
    _searchGeneration++;
    _repository.cancelSearch();

    if (query.isEmpty) {
      emit(_clearedSearchState());
      return;
    }

    if (query.length < ExploreSearchConfig.minimumQueryLength) {
      emit(
        state.copyWith(
          searchQuery: query,
          searchHasText: rawQuery.isNotEmpty,
          searchStatus: ExploreSearchStatus.idle,
          searchBooks: const [],
          searchPage: ExploreSearchConfig.initialPage,
          totalSearchResults: ExploreSearchConfig.emptyTotalCount,
          isLoadingMore: false,
          hasReachedSearchEnd: false,
          loadMoreError: false,
          searchErrorMessage: null,
        ),
      );
      return;
    }

    final generation = _searchGeneration;
    emit(
      state.copyWith(
        searchQuery: query,
        searchHasText: rawQuery.isNotEmpty,
        searchStatus: ExploreSearchStatus.waiting,
        searchBooks: const [],
        searchPage: ExploreSearchConfig.initialPage,
        totalSearchResults: ExploreSearchConfig.emptyTotalCount,
        isLoadingMore: false,
        hasReachedSearchEnd: false,
        loadMoreError: false,
        searchErrorMessage: null,
      ),
    );
    _searchDebounce = Timer(ExploreSearchConfig.debounceDuration, () {
      _performSearch(query, generation);
    });
  }

  Future<void> retrySearch() async {
    final query = state.searchQuery;
    if (query.length < ExploreSearchConfig.minimumQueryLength) return;
    _searchDebounce?.cancel();
    _repository.cancelSearch();
    final generation = ++_searchGeneration;
    await _performSearch(query, generation);
  }

  Future<void> _performSearch(String query, int generation) async {
    if (isClosed || generation != _searchGeneration) return;
    emit(
      state.copyWith(
        searchStatus: ExploreSearchStatus.loading,
        searchBooks: const [],
        searchPage: ExploreSearchConfig.initialPage,
        totalSearchResults: ExploreSearchConfig.emptyTotalCount,
        hasReachedSearchEnd: false,
        loadMoreError: false,
        searchErrorMessage: null,
      ),
    );

    var showedStale = false;
    final result = await _repository.searchBooks(
      query,
      ExploreSearchConfig.firstPage,
      onStale: (page) {
        if (isClosed || generation != _searchGeneration) return;
        showedStale = true;
        _emitSearchPage(page, ExploreSearchConfig.firstPage, append: false);
      },
    );
    if (isClosed || generation != _searchGeneration) return;
    switch (result) {
      case Success(value: final page):
        _emitSearchPage(page, ExploreSearchConfig.firstPage, append: false);
      case Error(failure: final failure):
        if (showedStale) return;
        emit(
          state.copyWith(
            searchStatus: ExploreSearchStatus.failure,
            searchErrorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> loadNextSearchPage() async {
    if (state.searchStatus != ExploreSearchStatus.success ||
        state.isLoadingMore ||
        state.hasReachedSearchEnd) {
      return;
    }

    final query = state.searchQuery;
    final pageNumber = state.searchPage + ExploreSearchConfig.firstPage;
    final generation = _searchGeneration;
    emit(state.copyWith(isLoadingMore: true, loadMoreError: false));

    final result = await _repository.searchBooks(query, pageNumber);
    if (isClosed || generation != _searchGeneration) return;
    switch (result) {
      case Success(value: final page):
        _emitSearchPage(page, pageNumber, append: true);
      case Error():
        emit(state.copyWith(isLoadingMore: false, loadMoreError: true));
    }
  }

  bool onSearchScroll(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification &&
        notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter <
            AppSizes.exploreSearchPaginationThreshold) {
      loadNextSearchPage();
    }
    return false;
  }

  bool onCategoryScroll(
    ScrollNotification notification,
    List<String> subjectKeys,
  ) {
    if (notification is ScrollUpdateNotification &&
        notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter <
            AppSizes.exploreSearchPaginationThreshold) {
      loadNextCategoryBooks(subjectKeys);
    }
    return false;
  }

  void scrollSearchToTop() {
    if (!searchResultsScrollController.hasClients) return;
    searchResultsScrollController.animateTo(
      0,
      duration: const Duration(
        milliseconds: AppSizes.scrollToTopAnimationMilliseconds,
      ),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> loadCategoryBooks(List<String> subjectKeys) async {
    _activeCategorySubjectKeys = List.unmodifiable(subjectKeys);
    final generation = ++_categoryBooksGeneration;
    emit(
      state.copyWith(
        categoryBooksStatus: ExploreCategoryBooksStatus.loading,
        categoryBooks: const [],
        categoryBooksErrorMessage: null,
        categoryNextOffset: 0,
        isLoadingMoreCategoryBooks: false,
        hasReachedCategoryBooksEnd: false,
        categoryBooksLoadMoreError: false,
      ),
    );

    var showedStale = false;
    final result = await _repository.loadCategoryBooks(
      subjectKeys,
      0,
      onStale: (page) {
        if (isClosed || generation != _categoryBooksGeneration) return;
        showedStale = true;
        emit(
          state.copyWith(
            categoryBooksStatus: ExploreCategoryBooksStatus.success,
            categoryBooks: _uniqueBooks(page.books),
            categoryBooksErrorMessage: null,
            categoryNextOffset: page.nextOffset,
            hasReachedCategoryBooksEnd: !page.hasMore,
          ),
        );
        _loadCategoryPagesUntilSearchMatch(state.categorySearchQuery);
      },
    );
    if (isClosed || generation != _categoryBooksGeneration) return;

    switch (result) {
      case Success(value: final page):
        emit(
          state.copyWith(
            categoryBooksStatus: page.books.isEmpty
                ? ExploreCategoryBooksStatus.empty
                : ExploreCategoryBooksStatus.success,
            categoryBooks: _uniqueBooks(page.books),
            categoryBooksErrorMessage: null,
            categoryNextOffset: page.nextOffset,
            hasReachedCategoryBooksEnd: !page.hasMore || page.books.isEmpty,
          ),
        );
        _loadCategoryPagesUntilSearchMatch(state.categorySearchQuery);
      case Error(failure: final failure):
        if (showedStale) return;
        emit(
          state.copyWith(
            categoryBooksStatus: ExploreCategoryBooksStatus.failure,
            categoryBooksErrorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> loadNextCategoryBooks(List<String> subjectKeys) async {
    if (state.categoryBooksStatus != ExploreCategoryBooksStatus.success ||
        state.isLoadingMoreCategoryBooks ||
        state.hasReachedCategoryBooksEnd) {
      return;
    }

    final generation = _categoryBooksGeneration;
    emit(
      state.copyWith(
        isLoadingMoreCategoryBooks: true,
        categoryBooksLoadMoreError: false,
      ),
    );

    final result = await _repository.loadCategoryBooks(
      subjectKeys,
      state.categoryNextOffset,
    );
    if (isClosed || generation != _categoryBooksGeneration) return;

    switch (result) {
      case Success(value: final page):
        final books = _uniqueBooks([...state.categoryBooks, ...page.books]);
        emit(
          state.copyWith(
            categoryBooksStatus: books.isEmpty
                ? ExploreCategoryBooksStatus.empty
                : ExploreCategoryBooksStatus.success,
            categoryBooks: books,
            categoryNextOffset: page.nextOffset,
            isLoadingMoreCategoryBooks: false,
            hasReachedCategoryBooksEnd: !page.hasMore || page.books.isEmpty,
            categoryBooksLoadMoreError: false,
          ),
        );
      case Error():
        emit(
          state.copyWith(
            isLoadingMoreCategoryBooks: false,
            categoryBooksLoadMoreError: true,
          ),
        );
    }
  }

  void _emitSearchPage(
    BookSearchPage page,
    int pageNumber, {
    required bool append,
  }) {
    final books = _uniqueBooks(
      append ? [...state.searchBooks, ...page.books] : page.books,
    );
    emit(
      state.copyWith(
        searchStatus: books.isEmpty
            ? ExploreSearchStatus.empty
            : ExploreSearchStatus.success,
        searchBooks: books,
        searchPage: pageNumber,
        totalSearchResults: page.totalCount,
        isLoadingMore: false,
        hasReachedSearchEnd:
            page.books.isEmpty || books.length >= page.totalCount,
        loadMoreError: false,
        searchErrorMessage: null,
      ),
    );
  }

  List<BookSummary> _uniqueBooks(List<BookSummary> books) {
    final unique = <String, BookSummary>{};
    for (final book in books) {
      unique.putIfAbsent(book.workId, () => book);
    }
    return unique.values.toList();
  }

  ExploreState _clearedSearchState() => state.copyWith(
    searchQuery: '',
    searchHasText: false,
    searchStatus: ExploreSearchStatus.idle,
    searchBooks: const [],
    searchPage: ExploreSearchConfig.initialPage,
    totalSearchResults: ExploreSearchConfig.emptyTotalCount,
    isLoadingMore: false,
    hasReachedSearchEnd: false,
    loadMoreError: false,
    searchErrorMessage: null,
  );

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    _repository.cancelSearch();
    searchResultsScrollController.dispose();
    searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    searchController.dispose();
    return super.close();
  }
}
