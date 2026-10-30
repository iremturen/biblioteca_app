import '../../domain/models/library_book.dart';

enum LibraryLoadStatus { initial, loading, success, failure }

enum LibraryFilter { all, wantToRead, reading, finished }

class LibraryState {
  const LibraryState({
    this.status = LibraryLoadStatus.initial,
    this.books = const [],
    this.filter = LibraryFilter.all,
    this.isMutating = false,
    this.errorMessage,
  });

  final LibraryLoadStatus status;
  final List<LibraryBook> books;
  final LibraryFilter filter;
  final bool isMutating;
  final String? errorMessage;

  List<LibraryBook> get filteredBooks => switch (filter) {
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
    bool? isMutating,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) => LibraryState(
    status: status ?? this.status,
    books: books ?? this.books,
    filter: filter ?? this.filter,
    isMutating: isMutating ?? this.isMutating,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
  );
}
