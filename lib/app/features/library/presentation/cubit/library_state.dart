import '../../domain/models/library_book.dart';

enum LibraryLoadStatus { initial, loading, success, empty, failure }

enum LibraryFilter { all, wantToRead, reading, finished }

class LibraryState {
  const LibraryState({
    this.status = LibraryLoadStatus.initial,
    this.books = const [],
    this.filter = LibraryFilter.all,
    this.searchQuery = '',
    this.isMutating = false,
    this.errorMessage,
    this.progressCurrentPageInput = '',
    this.progressTotalPagesInput = '',
    this.progressInputError,
    this.dialogRating = 0,
  });

  final LibraryLoadStatus status;
  final List<LibraryBook> books;
  final LibraryFilter filter;
  final String searchQuery;
  final bool isMutating;
  final String? errorMessage;
  final String progressCurrentPageInput;
  final String progressTotalPagesInput;
  final String? progressInputError;
  final int dialogRating;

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

  int get readingCount =>
      books.where((book) => book.shelf == LibraryShelfStatus.reading).length;

  int get finishedCount =>
      books.where((book) => book.shelf == LibraryShelfStatus.finished).length;

  LibraryState copyWith({
    LibraryLoadStatus? status,
    List<LibraryBook>? books,
    LibraryFilter? filter,
    String? searchQuery,
    bool? isMutating,
    String? errorMessage,
    bool clearErrorMessage = false,
    String? progressCurrentPageInput,
    String? progressTotalPagesInput,
    String? progressInputError,
    bool clearProgressInputError = false,
    int? dialogRating,
  }) => LibraryState(
    status: status ?? this.status,
    books: books ?? this.books,
    filter: filter ?? this.filter,
    searchQuery: searchQuery ?? this.searchQuery,
    isMutating: isMutating ?? this.isMutating,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
    progressCurrentPageInput:
        progressCurrentPageInput ?? this.progressCurrentPageInput,
    progressTotalPagesInput:
        progressTotalPagesInput ?? this.progressTotalPagesInput,
    progressInputError: clearProgressInputError
        ? null
        : progressInputError ?? this.progressInputError,
    dialogRating: dialogRating ?? this.dialogRating,
  );
}
