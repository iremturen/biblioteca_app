import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/models/library_book.dart';

part 'library_state.freezed.dart';

enum LibraryLoadStatus { initial, loading, success, empty, failure }

enum LibraryFilter { all, wantToRead, reading, finished }

enum CurrentlyReadingView { loading, failure, empty, books }

enum LibraryBookAction { startReading, finish, rate, note }

enum LibraryPageIndicator { progress, error, retry }

enum LibraryPageBodyView { failure, content }

enum LibraryBooksSliverView { loading, empty, noResults, books }

enum LibraryFinishedDetailsView { hidden, visible }

enum LibraryBookCardSectionView { hidden, visible }

enum LibraryBookFinishedDetailsContentView {
  empty,
  date,
  rating,
  dateAndRating,
}

enum LibraryPageIndicatorsView { hidden, visible }

enum LibraryPageIndicatorView { hidden, visible }

enum LibraryNoteActionView { add, edit }

enum LibraryPageCountView { configured, missing }

enum LibraryProgressErrorView { hidden, visible }

enum LibraryActionEnabledView { enabled, disabled }

enum LibraryDialogResultView { cancelled, selected }

/// Kitaplık ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class LibraryState with _$LibraryState {
  const LibraryState._();

  const factory LibraryState({
    @Default(LibraryLoadStatus.initial) LibraryLoadStatus status,
    @Default([]) List<LibraryBook> books,
    @Default(LibraryFilter.all) LibraryFilter filter,
    @Default('') String searchQuery,
    @Default(false) bool searchHasFocus,
    @Default(false) bool searchHasText,
    @Default(false) bool isMutating,
    String? errorMessage,
    @Default('') String progressCurrentPageInput,
    @Default('') String progressTotalPagesInput,
    String? progressInputError,
  }) = _LibraryState;

  List<LibraryBook> get _booksForSelectedFilter => booksFor(filter);

  List<LibraryBook> booksFor(LibraryFilter filter) => switch (filter) {
    LibraryFilter.all => books,
    LibraryFilter.wantToRead =>
      books
          .where((book) => book.shelf == LibraryShelfStatus.wantToRead)
          .toList(growable: false),
    LibraryFilter.reading =>
      books
          .where((book) => book.shelf == LibraryShelfStatus.reading)
          .toList(growable: false),
    LibraryFilter.finished =>
      books
          .where((book) => book.shelf == LibraryShelfStatus.finished)
          .toList(growable: false),
  };

  List<LibraryBook> get filteredBooks {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _booksForSelectedFilter;
    return _booksForSelectedFilter
        .where(
          (book) =>
              book.book.title.toLowerCase().contains(query) ||
              book.book.authorNames.any(
                (author) => author.toLowerCase().contains(query),
              ),
        )
        .toList(growable: false);
  }

  List<LibraryBook> get currentlyReadingBooks => books
      .where((book) => book.shelf == LibraryShelfStatus.reading)
      .toList(growable: false);

  int finishedBooksInYear(int year) => books
      .where(
        (book) =>
            book.shelf == LibraryShelfStatus.finished &&
            book.finishedAt?.year == year,
      )
      .length;

  List<LibraryBook> get reviewBooks => books
      .where(
        (book) => book.rating != null || (book.note ?? '').trim().isNotEmpty,
      )
      .toList(growable: false);

  int get reviewCount => reviewBooks.length;

  int get readingCount =>
      books.where((book) => book.shelf == LibraryShelfStatus.reading).length;

  int get finishedCount =>
      books.where((book) => book.shelf == LibraryShelfStatus.finished).length;
}
