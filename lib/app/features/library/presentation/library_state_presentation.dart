part of 'library_presentation_imports.dart';

enum LibraryPageView { failure, content }

enum LibraryBooksView { loading, empty, searchEmpty, filterEmpty, content }

extension LibraryPagePresentation on LibraryState {
  LibraryPageView get pageView =>
      status == LibraryLoadStatus.failure && books.isEmpty
      ? LibraryPageView.failure
      : LibraryPageView.content;

  LibraryBooksView get booksView => switch ((
    status,
    books.isEmpty,
    filteredBooks.isEmpty,
    searchQuery.trim().isNotEmpty,
  )) {
    (LibraryLoadStatus.loading, true, _, _) => LibraryBooksView.loading,
    (LibraryLoadStatus.empty, _, _, _) => LibraryBooksView.empty,
    (_, _, true, true) => LibraryBooksView.searchEmpty,
    (_, _, true, false) => LibraryBooksView.filterEmpty,
    _ => LibraryBooksView.content,
  };

  String? errorMessageWithReview(String? reviewError) =>
      reviewError ?? errorMessage;

  bool get showStatusProgress =>
      (status == LibraryLoadStatus.loading || isMutating) && books.isNotEmpty;

  bool get showFailureRetry =>
      status == LibraryLoadStatus.failure && books.isNotEmpty;

  bool get showBottomClearance => filteredBooks.isEmpty;
}

extension LibraryBookPresentation on LibraryBook {
  bool get hasNote => note?.trim().isNotEmpty == true;
  bool get hasAuthorName => book.authorNames.isNotEmpty;
  bool get isFinished => shelf == LibraryShelfStatus.finished;
  bool get isReading => shelf == LibraryShelfStatus.reading;
  String get displayAuthorNames => hasAuthorName
      ? book.authorNames.join(', ')
      : AppStrings.exploreUnknownAuthor;
}
