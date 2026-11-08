import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/utils/format_date.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';
import '../../domain/repositories/library_repository.dart';
import 'library_state.dart';

export 'library_state.dart';

class LibraryBookActionPresentation {
  const LibraryBookActionPresentation({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

enum ProfileLibraryView { loading, empty, shelves }

enum ProfileReviewsView { empty, reviews }

class ProfileLibraryShelfPresentation {
  const ProfileLibraryShelfPresentation({
    required this.filter,
    required this.label,
    required this.books,
  });

  final LibraryFilter filter;
  final String label;
  final List<LibraryBook> books;
}

/// Kitaplık ekranının işlemlerini ve state geçişlerini yönetir.
class LibraryCubit extends Cubit<LibraryState> {
  static const _profileShelfFilters = [
    LibraryFilter.wantToRead,
    LibraryFilter.reading,
    LibraryFilter.finished,
  ];
  LibraryCubit(this._repository, {Stream<String?>? userIds})
    : super(const LibraryState()) {
    _userIds = userIds?.listen(_onUserChanged);
    searchFocusNode.addListener(_onSearchFocusChanged);
  }

  final LibraryRepository _repository;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  int _loadGeneration = 0;
  String? _activeUserId;
  var _hasUserEvent = false;
  StreamSubscription<String?>? _userIds;

  ProfileLibraryView get profileLibraryView => profileLibraryViewFor(state);

  static ProfileLibraryView profileLibraryViewFor(LibraryState value) =>
      switch ((value.books.isNotEmpty, value.status)) {
        (true, _) => ProfileLibraryView.shelves,
        (false, LibraryLoadStatus.loading) => ProfileLibraryView.loading,
        _ => ProfileLibraryView.empty,
      };

  List<ProfileLibraryShelfPresentation> get profileShelfPresentations =>
      profileShelfPresentationsFor(state);

  static List<ProfileLibraryShelfPresentation> profileShelfPresentationsFor(
    LibraryState value,
  ) => [
    for (final filter in _profileShelfFilters)
      ProfileLibraryShelfPresentation(
        filter: filter,
        label: profileShelfLabel(filter),
        books: value.booksFor(filter),
      ),
  ];

  static String profileShelfLabel(LibraryFilter filter) => switch (filter) {
    LibraryFilter.wantToRead => AppStrings.libraryShelfWantToRead,
    LibraryFilter.reading => AppStrings.libraryShelfReading,
    LibraryFilter.finished => AppStrings.libraryShelfFinished,
    LibraryFilter.all => AppStrings.libraryShelfWantToRead,
  };

  ProfileReviewsView get profileReviewsView => profileReviewsViewFor(state);

  static ProfileReviewsView profileReviewsViewFor(LibraryState value) =>
      value.reviewBooks.isEmpty
      ? ProfileReviewsView.empty
      : ProfileReviewsView.reviews;

  void _onSearchFocusChanged() {
    final hasFocus = searchFocusNode.hasFocus;
    if (state.searchHasFocus == hasFocus) return;
    emit(state.copyWith(searchHasFocus: hasFocus));
  }

  LibraryBook? findBook(String workId) =>
      state.books.where((book) => book.book.workId == workId).firstOrNull;

  String shelfLabel(LibraryShelfStatus shelf) => {
    LibraryShelfStatus.wantToRead: AppStrings.libraryShelfWantToRead,
    LibraryShelfStatus.reading: AppStrings.libraryShelfReading,
    LibraryShelfStatus.finished: AppStrings.libraryShelfFinished,
  }[shelf]!;

  Color shelfColor(LibraryShelfStatus shelf) => {
    LibraryShelfStatus.wantToRead: AppColors.terracotta,
    LibraryShelfStatus.reading: AppColors.primary,
    LibraryShelfStatus.finished: AppColors.mustardGold,
  }[shelf]!;

  String authorLabel(LibraryBook book) => book.book.authorNames.isEmpty
      ? AppStrings.exploreUnknownAuthor
      : book.book.authorNames.join(', ');

  LibraryBookCardSectionView progressSectionView(LibraryBook book) =>
      book.shelf == LibraryShelfStatus.reading
      ? LibraryBookCardSectionView.visible
      : LibraryBookCardSectionView.hidden;

  LibraryBookCardSectionView shelfActionsView(bool showActions) => showActions
      ? LibraryBookCardSectionView.visible
      : LibraryBookCardSectionView.hidden;

  LibraryFinishedDetailsView finishedDetailsView(LibraryBook book) =>
      book.shelf == LibraryShelfStatus.finished
      ? LibraryFinishedDetailsView.visible
      : LibraryFinishedDetailsView.hidden;

  LibraryBookFinishedDetailsContentView finishedDetailsContentView(
    LibraryBook book,
  ) => switch ((book.finishedAt != null, book.rating != null)) {
    (false, false) => LibraryBookFinishedDetailsContentView.empty,
    (true, false) => LibraryBookFinishedDetailsContentView.date,
    (false, true) => LibraryBookFinishedDetailsContentView.rating,
    (true, true) => LibraryBookFinishedDetailsContentView.dateAndRating,
  };

  String finishedDateLabel(LibraryBook book) =>
      book.finishedAt == null ? '' : formatDate(book.finishedAt!);

  int ratingValue(LibraryBook book) => book.rating ?? 0;

  VoidCallback? ratingDialogConfirmAction(int rating, VoidCallback action) =>
      rating > 0 ? action : null;

  LibraryNoteActionView noteActionView(LibraryBook book) =>
      book.note?.trim().isNotEmpty == true
      ? LibraryNoteActionView.edit
      : LibraryNoteActionView.add;

  LibraryPageCountView pageCountView(LibraryBook book) =>
      book.totalPages != null && book.totalPages! > 0
      ? LibraryPageCountView.configured
      : LibraryPageCountView.missing;

  String progressPageCountLabel(LibraryBook book) =>
      '${book.effectiveCurrentPage} / ${book.totalPages} ${AppStrings.libraryProgressPagesUnit}';

  LibraryProgressErrorView get progressErrorView =>
      state.progressInputError == null
      ? LibraryProgressErrorView.hidden
      : LibraryProgressErrorView.visible;

  LibraryActionEnabledView actionEnabledView(bool isBusy) => isBusy
      ? LibraryActionEnabledView.disabled
      : LibraryActionEnabledView.enabled;

  LibraryDialogResultView dialogResultView(Object? result) => result == null
      ? LibraryDialogResultView.cancelled
      : LibraryDialogResultView.selected;

  void dispatchDialogResult<T>(T? result, ValueChanged<T> onSelected) =>
      <LibraryDialogResultView, VoidCallback>{
        LibraryDialogResultView.cancelled: () {},
        LibraryDialogResultView.selected: () => onSelected(result as T),
      }[dialogResultView(result)]!();

  Future<void> dispatchAsyncDialogResult<T>(
    T? result,
    Future<void> Function(T) onSelected,
  ) async {
    final handlers = <LibraryDialogResultView, Future<void> Function()>{
      LibraryDialogResultView.cancelled: () async {},
      LibraryDialogResultView.selected: () async => onSelected(result as T),
    };
    await handlers[dialogResultView(result)]!();
  }

  String get pageLoadErrorMessage =>
      state.errorMessage ?? AppStrings.libraryLoadFailed;

  String get progressInputErrorMessage => state.progressInputError ?? '';

  String pageIndicatorErrorMessage(String? reviewError) =>
      reviewError ?? state.errorMessage ?? '';

  String filterLabel(LibraryFilter filter) => {
    LibraryFilter.all: AppStrings.libraryFilterAll,
    LibraryFilter.wantToRead: AppStrings.libraryFilterWantToRead,
    LibraryFilter.reading: AppStrings.libraryFilterReading,
    LibraryFilter.finished: AppStrings.libraryFilterFinished,
  }[filter]!;

  List<LibraryBookAction> actionsForShelf(LibraryShelfStatus shelf) => {
    LibraryShelfStatus.wantToRead: [LibraryBookAction.startReading],
    LibraryShelfStatus.reading: [
      LibraryBookAction.finish,
      LibraryBookAction.note,
    ],
    LibraryShelfStatus.finished: [
      LibraryBookAction.rate,
      LibraryBookAction.note,
    ],
  }[shelf]!;

  LibraryBookActionPresentation actionPresentation(
    LibraryBook book,
    LibraryBookAction action,
  ) => {
    LibraryBookAction.startReading: const LibraryBookActionPresentation(
      label: AppStrings.libraryStartReading,
      icon: CupertinoIcons.book,
    ),
    LibraryBookAction.finish: const LibraryBookActionPresentation(
      label: AppStrings.libraryFinishBook,
      icon: CupertinoIcons.checkmark_seal,
    ),
    LibraryBookAction.rate: const LibraryBookActionPresentation(
      label: AppStrings.libraryRateBook,
      icon: CupertinoIcons.star,
    ),
    LibraryBookAction.note: LibraryBookActionPresentation(
      label: <LibraryNoteActionView, String>{
        LibraryNoteActionView.add: AppStrings.libraryAddNote,
        LibraryNoteActionView.edit: AppStrings.libraryEditNote,
      }[noteActionView(book)]!,
      icon: <LibraryNoteActionView, IconData>{
        LibraryNoteActionView.add: CupertinoIcons.doc_text,
        LibraryNoteActionView.edit: CupertinoIcons.pencil,
      }[noteActionView(book)]!,
    ),
  }[action]!;

  CurrentlyReadingView get currentlyReadingView {
    if (state.currentlyReadingBooks.isNotEmpty) {
      return CurrentlyReadingView.books;
    }
    if (state.status == LibraryLoadStatus.failure) {
      return CurrentlyReadingView.failure;
    }
    if (state.status == LibraryLoadStatus.loading && state.books.isEmpty) {
      return CurrentlyReadingView.loading;
    }
    return CurrentlyReadingView.empty;
  }

  LibraryPageBodyView get pageBodyView =>
      state.status == LibraryLoadStatus.failure && state.books.isEmpty
      ? LibraryPageBodyView.failure
      : LibraryPageBodyView.content;

  LibraryBooksSliverView get booksSliverView {
    if (state.status == LibraryLoadStatus.loading && state.books.isEmpty) {
      return LibraryBooksSliverView.loading;
    }
    if (state.status == LibraryLoadStatus.empty) {
      return LibraryBooksSliverView.empty;
    }
    if (state.filteredBooks.isEmpty) {
      return LibraryBooksSliverView.noResults;
    }
    return LibraryBooksSliverView.books;
  }

  bool get showBooksBottomClearance => state.filteredBooks.isEmpty;

  String get filteredBooksEmptyMessage => state.searchQuery.trim().isNotEmpty
      ? AppStrings.librarySearchEmpty
      : AppStrings.libraryFilterEmpty;

  List<LibraryPageIndicator> pageIndicators({
    required bool isReviewSaving,
    required String? reviewError,
  }) => [
    if ((state.status == LibraryLoadStatus.loading || isReviewSaving) &&
        state.books.isNotEmpty)
      LibraryPageIndicator.progress,
    if ((reviewError ?? state.errorMessage) != null && state.books.isNotEmpty)
      LibraryPageIndicator.error,
    if (state.status == LibraryLoadStatus.failure && state.books.isNotEmpty)
      LibraryPageIndicator.retry,
  ];

  LibraryPageIndicatorsView pageIndicatorsView({
    required bool isReviewSaving,
    required String? reviewError,
  }) =>
      pageIndicators(
        isReviewSaving: isReviewSaving,
        reviewError: reviewError,
      ).isEmpty
      ? LibraryPageIndicatorsView.hidden
      : LibraryPageIndicatorsView.visible;

  LibraryPageIndicatorView pageIndicatorView(
    LibraryPageIndicator indicator, {
    required bool isReviewSaving,
    required String? reviewError,
  }) =>
      pageIndicators(
        isReviewSaving: isReviewSaving,
        reviewError: reviewError,
      ).contains(indicator)
      ? LibraryPageIndicatorView.visible
      : LibraryPageIndicatorView.hidden;

  void _onUserChanged(String? userId) {
    if (_hasUserEvent && userId == _activeUserId) return;
    final accountChanged = _hasUserEvent;
    _hasUserEvent = true;
    _activeUserId = userId;
    if (userId == null) {
      _loadGeneration++;
      if (!isClosed) emit(const LibraryState());
      return;
    }
    if (accountChanged && !isClosed) {
      emit(const LibraryState(status: LibraryLoadStatus.loading));
    }
    load();
  }

  @override
  Future<void> close() {
    _userIds?.cancel();
    searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    searchController.dispose();
    return super.close();
  }

  void beginProgressEdit({required int currentPage, int? totalPages}) {
    emit(
      state.copyWith(
        progressCurrentPageInput: currentPage.toString(),
        progressTotalPagesInput: totalPages?.toString() ?? '',
        progressInputError: null,
      ),
    );
  }

  void updateProgressCurrentPageInput(String value) {
    emit(
      state.copyWith(progressCurrentPageInput: value, progressInputError: null),
    );
  }

  void updateProgressTotalPagesInput(String value) {
    emit(
      state.copyWith(progressTotalPagesInput: value, progressInputError: null),
    );
  }

  (int, int)? validateProgressInput() {
    final currentPage = int.tryParse(state.progressCurrentPageInput);
    final totalPages = int.tryParse(state.progressTotalPagesInput);
    if (currentPage == null ||
        totalPages == null ||
        totalPages <= 0 ||
        currentPage < 0 ||
        currentPage > totalPages) {
      emit(
        state.copyWith(progressInputError: AppStrings.libraryProgressInvalid),
      );
      return null;
    }
    return (currentPage, totalPages);
  }

  void clearDialogInputs() {
    emit(
      state.copyWith(
        progressCurrentPageInput: '',
        progressTotalPagesInput: '',
        progressInputError: null,
      ),
    );
  }

  Future<void> load() async {
    final generation = ++_loadGeneration;
    emit(state.copyWith(status: LibraryLoadStatus.loading, errorMessage: null));
    final result = await _repository.loadBooks();
    if (isClosed || generation != _loadGeneration) return;

    switch (result) {
      case Success(value: final books):
        emit(
          state.copyWith(
            status: books.isEmpty
                ? LibraryLoadStatus.empty
                : LibraryLoadStatus.success,
            books: books,
            isMutating: false,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            status: LibraryLoadStatus.failure,
            errorMessage: FailureMessage.of(failure),
            isMutating: false,
          ),
        );
    }
  }

  Future<List<LibraryBook>> loadBooksForUsername(String username) async {
    final result = await _repository.loadBooksForUsername(username);
    return switch (result) {
      Success(value: final books) => books,
      Error(failure: final failure) => throw Exception(
        FailureMessage.of(failure),
      ),
    };
  }

  void selectFilter(LibraryFilter filter) {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter));
  }

  void onSearchChanged(String query) {
    emit(state.copyWith(searchQuery: query, searchHasText: query.isNotEmpty));
  }

  void clearSearch() {
    searchController.clear();
    onSearchChanged('');
  }

  Future<void> saveBook(BookSummary book, LibraryShelfStatus shelf) async {
    _loadGeneration++;
    emit(state.copyWith(isMutating: true, errorMessage: null));
    final result = await _repository.saveBook(book, shelf);
    if (isClosed) return;

    switch (result) {
      case Success(value: final savedBook):
        final books = [
          savedBook,
          ...state.books.where((item) => item.book.workId != book.workId),
        ];
        emit(
          state.copyWith(
            status: LibraryLoadStatus.success,
            books: books,
            isMutating: false,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<void> updateShelf(String workId, LibraryShelfStatus shelf) async {
    emit(state.copyWith(isMutating: true, errorMessage: null));
    final result = await _repository.updateShelf(workId, shelf);
    if (isClosed) return;

    switch (result) {
      case Success(value: final updatedBook):
        emit(
          state.copyWith(
            books: [
              for (final item in state.books)
                if (item.book.workId == workId) updatedBook else item,
            ],
            isMutating: false,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }

  Future<bool> updateProgress(
    String workId,
    int currentPage,
    int totalPages,
  ) async {
    final currentBooks = state.books;
    LibraryBook? currentBook;
    for (final item in currentBooks) {
      if (item.book.workId == workId) {
        currentBook = item;
        break;
      }
    }
    final originalBook = currentBook;
    final page = totalPages > 0 ? currentPage.clamp(0, totalPages).toInt() : 0;
    final percent = totalPages > 0 ? (page * 100 / totalPages).floor() : 0;
    final isFinished = totalPages > 0 && page == totalPages;
    final optimisticBook = originalBook == null
        ? null
        : LibraryBook(
            book: originalBook.book,
            shelf: isFinished
                ? LibraryShelfStatus.finished
                : LibraryShelfStatus.reading,
            progressPercent: percent,
            currentPage: page,
            totalPages: totalPages > 0 ? totalPages : null,
            finishedAt: isFinished
                ? originalBook.finishedAt ?? DateTime.now()
                : null,
            rating: originalBook.rating,
            note: originalBook.note,
          );
    emit(
      state.copyWith(
        books: optimisticBook == null
            ? currentBooks
            : [
                for (final item in currentBooks)
                  if (item.book.workId == workId) optimisticBook else item,
              ],
        isMutating: true,
        errorMessage: null,
      ),
    );
    final result = await _repository.updateProgress(
      workId,
      currentPage,
      totalPages,
    );
    if (isClosed) return false;

    switch (result) {
      case Success(value: final updatedBook):
        emit(
          state.copyWith(
            books: [
              for (final item in state.books)
                if (item.book.workId == workId) updatedBook else item,
            ],
            isMutating: false,
            errorMessage: null,
          ),
        );
        return true;
      case Error(failure: final failure):
        emit(
          state.copyWith(
            books: originalBook == null
                ? state.books
                : [
                    for (final item in state.books)
                      if (item.book.workId == workId) originalBook else item,
                  ],
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
        return false;
    }
  }

  void updateBookRating(String workId, int rating) {
    emit(
      state.copyWith(
        books: [
          for (final item in state.books)
            if (item.book.workId == workId)
              item.copyWith(rating: rating)
            else
              item,
        ],
      ),
    );
  }

  void applySavedRating({
    required bool saved,
    required String workId,
    required int? rating,
  }) {
    if (saved && !isClosed && rating != null) updateBookRating(workId, rating);
  }

  void updateBookNote(String workId, String? note) {
    emit(
      state.copyWith(
        books: [
          for (final item in state.books)
            if (item.book.workId == workId)
              item.copyWith(note: note, clearNote: note == null)
            else
              item,
        ],
      ),
    );
  }

  void applySavedNote({
    required bool saved,
    required String workId,
    required String? note,
  }) {
    if (!saved || isClosed || note == null) return;
    final normalizedNote = note.trim();
    updateBookNote(workId, normalizedNote.isEmpty ? null : normalizedNote);
  }

  void clearBookReview(String workId) {
    if (isClosed) return;
    emit(
      state.copyWith(
        books: [
          for (final item in state.books)
            if (item.book.workId == workId)
              item.copyWith(clearRating: true, clearNote: true)
            else
              item,
        ],
      ),
    );
  }

  Future<void> removeBook(String workId) async {
    emit(state.copyWith(isMutating: true, errorMessage: null));
    final result = await _repository.removeBook(workId);
    if (isClosed) return;

    switch (result) {
      case Success():
        final books = state.books
            .where((item) => item.book.workId != workId)
            .toList(growable: false);
        emit(
          state.copyWith(
            status: books.isEmpty
                ? LibraryLoadStatus.empty
                : LibraryLoadStatus.success,
            books: books,
            isMutating: false,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isMutating: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }
}
