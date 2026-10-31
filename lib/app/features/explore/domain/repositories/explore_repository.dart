import '../../../../../core/errors/result.dart';
import '../models/book_search_page.dart';
import '../models/subject_books_page.dart';
import '../../../../common/domain/models/book_summary.dart';

abstract class ExploreRepository {
  Future<Result<List<BookSummary>>> loadTrendingBooks();

  Future<Result<SubjectBooksPage>> loadCategoryBooks(
    List<String> subjectKeys,
    int offset,
  );

  Future<Result<BookSearchPage>> searchBooks(String query, int page);

  void cancelSearch();
}
