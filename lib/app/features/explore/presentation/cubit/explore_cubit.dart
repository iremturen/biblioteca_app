import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/constants/explore_search_config.dart';
import '../../domain/models/book_search_page.dart';
import '../../domain/models/book_summary.dart';
import '../../domain/repositories/explore_repository.dart';

enum ExploreStatus { initial, loading, success, empty, failure }

enum ExploreSearchStatus { idle, waiting, loading, success, empty, failure }

class ExploreState {
  const ExploreState({
    this.status = ExploreStatus.initial,
    this.errorMessage,
    this.trendingBooks = const [],
    this.searchQuery = '',
    this.searchStatus = ExploreSearchStatus.idle,
    this.searchErrorMessage,
    this.searchBooks = const [],
    this.searchPage = 0,
    this.totalSearchResults = 0,
    this.isLoadingMore = false,
    this.hasReachedSearchEnd = false,
    this.loadMoreError = false,
  });

  final ExploreStatus status;
  final String? errorMessage;
  final List<BookSummary> trendingBooks;
  final String searchQuery;
  final ExploreSearchStatus searchStatus;
  final String? searchErrorMessage;
  final List<BookSummary> searchBooks;
  final int searchPage;
  final int totalSearchResults;
  final bool isLoadingMore;
  final bool hasReachedSearchEnd;
  final bool loadMoreError;

  ExploreState copyWith({
    ExploreStatus? status,
    String? errorMessage,
    bool clearErrorMessage = false,
    List<BookSummary>? trendingBooks,
    String? searchQuery,
    ExploreSearchStatus? searchStatus,
    String? searchErrorMessage,
    bool clearSearchErrorMessage = false,
    List<BookSummary>? searchBooks,
    int? searchPage,
    int? totalSearchResults,
    bool? isLoadingMore,
    bool? hasReachedSearchEnd,
    bool? loadMoreError,
  }) {
    return ExploreState(
      status: status ?? this.status,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      trendingBooks: trendingBooks ?? this.trendingBooks,
      searchQuery: searchQuery ?? this.searchQuery,
      searchStatus: searchStatus ?? this.searchStatus,
      searchErrorMessage: clearSearchErrorMessage
          ? null
          : searchErrorMessage ?? this.searchErrorMessage,
      searchBooks: searchBooks ?? this.searchBooks,
      searchPage: searchPage ?? this.searchPage,
      totalSearchResults: totalSearchResults ?? this.totalSearchResults,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedSearchEnd: hasReachedSearchEnd ?? this.hasReachedSearchEnd,
      loadMoreError: loadMoreError ?? this.loadMoreError,
    );
  }
}

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._repository) : super(const ExploreState());

  final ExploreRepository _repository;
  Timer? _searchDebounce;
  int _searchGeneration = 0;

  Future<void> load() async {
    if (state.status == ExploreStatus.loading) return;
    emit(
      state.copyWith(status: ExploreStatus.loading, clearErrorMessage: true),
    );
    final result = await _repository.loadTrendingBooks();
    switch (result) {
      case Success(value: final books):
        emit(
          state.copyWith(
            status: books.isEmpty ? ExploreStatus.empty : ExploreStatus.success,
            trendingBooks: books,
            clearErrorMessage: true,
          ),
        );
      case Error(failure: final failure):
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
          searchPage: 0,
          totalSearchResults: 0,
          isLoadingMore: false,
          hasReachedSearchEnd: false,
          loadMoreError: false,
          clearSearchErrorMessage: true,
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
        searchPage: 0,
        totalSearchResults: 0,
        isLoadingMore: false,
        hasReachedSearchEnd: false,
        loadMoreError: false,
        clearSearchErrorMessage: true,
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
        searchPage: 0,
        totalSearchResults: 0,
        hasReachedSearchEnd: false,
        loadMoreError: false,
        clearSearchErrorMessage: true,
      ),
    );

    final result = await _repository.searchBooks(query, 1);
    if (isClosed || generation != _searchGeneration) return;
    switch (result) {
      case Success(value: final page):
        _emitSearchPage(page, 1, append: false);
      case Error(failure: final failure):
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
    final pageNumber = state.searchPage + 1;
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

  Future<Result<List<BookSummary>>> loadCategoryBooks(
    List<String> subjectKeys,
  ) => _repository.loadCategoryBooks(subjectKeys);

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
        clearSearchErrorMessage: true,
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
    searchPage: 0,
    totalSearchResults: 0,
    isLoadingMore: false,
    hasReachedSearchEnd: false,
    loadMoreError: false,
    clearSearchErrorMessage: true,
  );

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    _repository.cancelSearch();
    return super.close();
  }
}
