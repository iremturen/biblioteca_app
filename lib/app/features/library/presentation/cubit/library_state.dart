import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/models/library_book.dart';

part 'library_state.freezed.dart';

enum LibraryLoadStatus { initial, loading, success, empty, failure }

enum LibraryFilter { all, wantToRead, reading, finished }

enum ReviewListView { loading, failure, empty, content }

/// Kitaplık ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class LibraryState with _$LibraryState {
  const LibraryState._();

  const factory LibraryState({
    @Default(LibraryLoadStatus.initial) LibraryLoadStatus status,
    @Default([]) List<LibraryBook> books,
    @Default(LibraryFilter.all) LibraryFilter filter,
    @Default('') String searchQuery,
    @Default(false) bool isMutating,
    String? errorMessage,
    @Default('') String progressCurrentPageInput,
    @Default('') String progressTotalPagesInput,
    String? progressInputError,
  }) = _LibraryState;

  List<LibraryBook> get _booksForSelectedFilter => switch (filter) {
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

  int get readingCount =>
      books.where((book) => book.shelf == LibraryShelfStatus.reading).length;

  int get finishedCount =>
      books.where((book) => book.shelf == LibraryShelfStatus.finished).length;

  List<LibraryBook> get reviewBooks => books
      .where(
        (book) => book.rating != null || book.note?.trim().isNotEmpty == true,
      )
      .toList(growable: false);

  ReviewListView get reviewView =>
      switch ((status, books.isEmpty, reviewBooks.isEmpty)) {
        (LibraryLoadStatus.loading, true, _) => ReviewListView.loading,
        (LibraryLoadStatus.failure, true, _) => ReviewListView.failure,
        (_, _, true) => ReviewListView.empty,
        _ => ReviewListView.content,
      };
}
