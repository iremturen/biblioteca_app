import '../../../../common/domain/models/book_summary.dart';

class AuthorWorksListModel {
  const AuthorWorksListModel({
    required this.books,
    required this.authorName,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasReachedEnd,
    required this.errorMessage,
  });

  final List<BookSummary> books;
  final String authorName;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedEnd;
  final String? errorMessage;
}
