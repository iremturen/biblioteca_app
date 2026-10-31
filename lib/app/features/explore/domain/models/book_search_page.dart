import '../../../../common/domain/models/book_summary.dart';

class BookSearchPage {
  final int totalCount;
  final List<BookSummary> books;

  const BookSearchPage({required this.totalCount, required this.books});
}
