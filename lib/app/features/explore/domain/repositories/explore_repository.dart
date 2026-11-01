import '../../../../../core/errors/result.dart';
import '../models/book_search_page.dart';
import '../models/subject_books_page.dart';
import '../models/trending_period.dart';
import '../../../../common/domain/models/book_summary.dart';

/// Keşif verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class ExploreRepository {
  Future<Result<List<BookSummary>>> loadTrendingBooks(
    TrendingPeriod period, {
    void Function(List<BookSummary> books)? onStale,
  });

  Future<Result<SubjectBooksPage>> loadCategoryBooks(
    List<String> subjectKeys,
    int offset, {
    void Function(SubjectBooksPage page)? onStale,
  });

  Future<Result<BookSearchPage>> searchBooks(
    String query,
    int page, {
    void Function(BookSearchPage page)? onStale,
  });

  void cancelSearch();
}
