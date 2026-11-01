import '../../../../common/domain/models/book_summary.dart';

/// Keşif alanında kullanılan temel iş modelidir.
class BookSearchPage {
  final int totalCount;
  final List<BookSummary> books;

  const BookSearchPage({required this.totalCount, required this.books});
}
