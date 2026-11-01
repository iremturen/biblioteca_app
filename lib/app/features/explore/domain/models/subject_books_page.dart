import '../../../../common/domain/models/book_summary.dart';

/// Keşif alanında kullanılan temel iş modelidir.
class SubjectBooksPage {
  const SubjectBooksPage({
    required this.books,
    required this.nextOffset,
    required this.hasMore,
  });

  final List<BookSummary> books;
  final int nextOffset;
  final bool hasMore;
}
