import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/constants/explore_search_config.dart';
import '../../domain/models/book_search_page.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/repositories/explore_repository.dart';
import 'explore_state.dart';

export 'explore_state.dart';

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._repository) : super(const ExploreState());

  final ExploreRepository _repository;
  Timer? _searchDebounce;
  int _searchGeneration = ExploreSearchConfig.initialGeneration;
  int _categoryBooksGeneration = ExploreSearchConfig.initialGeneration;

  Future<void> load() async {
    if (isClosed || state.status == ExploreStatus.loading) return;
    emit(state.copyWith(status: ExploreStatus.loading, errorMessage: null));
    var showedStale = false;
    final result = await _repository.loadTrendingBooks(
      onStale: (books) {
        if (isClosed) return;
        showedStale = true;
        emit(
          state.copyWith(
            status: ExploreStatus.success,
            trendingBooks: books,
            errorMessage: null,
          ),
        );
      },
    );
    if (isClosed) return;
    switch (result) {
      case Success(value: final books):
        emit(
          state.copyWith(
            status: books.isEmpty ? ExploreStatus.empty : ExploreStatus.success,
            trendingBooks: books,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        if (showedStale) return;
        emit(
          state.copyWith(
            status: ExploreStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  void onSearchChanged(String rawQuery) {
    final query = rawQuery.trim();
    if (query == state.searchQuery) return;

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

  Future<void> loadCategoryBooks(List<String> subjectKeys) async {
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
    return super.close();
  }
}
