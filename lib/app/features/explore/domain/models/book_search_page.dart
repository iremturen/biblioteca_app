import 'book_summary.dart';

class BookSearchPage {
  const BookSearchPage({required this.totalCount, required this.books});

  final int totalCount;
  final List<BookSummary> books;
}
