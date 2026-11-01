import '../../../../common/domain/models/book_summary.dart';

/// Yazar detayı alanında kullanılan temel iş modelidir.
class AuthorWorksPage {
  const AuthorWorksPage({
    required this.books,
    required this.nextOffset,
    required this.hasMore,
  });

  final List<BookSummary> books;
  final int nextOffset;
  final bool hasMore;
}
