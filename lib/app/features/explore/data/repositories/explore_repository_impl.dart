import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/book_search_page.dart';
import '../../domain/models/subject_books_page.dart';
import '../../domain/models/trending_period.dart';
import '../../domain/repositories/explore_repository.dart';
import '../datasources/explore_data_source.dart';
import '../dto/subject_book_dto.dart';

/// Keşif verilerini data source katmanından alıp domain sonucuna dönüştürür.
class ExploreRepositoryImpl implements ExploreRepository {
  final ExploreDataSource _dataSource;

  ExploreRepositoryImpl(this._dataSource);

  @override
  Future<Result<List<BookSummary>>> loadTrendingBooks(
    TrendingPeriod period, {
    void Function(List<BookSummary> books)? onStale,
  }) async {
    try {
      final books = await _dataSource.loadTrendingBooks(
        period,
        onStale: onStale == null
            ? null
            : (cached) {
                final books = cached.map((book) => book.toEntity()).toList();
                if (books.isNotEmpty) onStale(books);
              },
      );
      return Success(books.map((book) => book.toEntity()).toList());
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  @override
  Future<Result<SubjectBooksPage>> loadCategoryBooks(
    List<String> subjectKeys,
    int offset, {
    void Function(SubjectBooksPage page)? onStale,
  }) async {
    try {
      final page = await _dataSource.loadCategoryBooks(
        subjectKeys,
        offset,
        onStale: onStale == null
            ? null
            : (cached) {
                final page = _subjectPage(cached);
                if (page.books.isNotEmpty) onStale(page);
              },
      );
      return Success(_subjectPage(page));
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  @override
  Future<Result<BookSearchPage>> searchBooks(
    String query,
    int page, {
    void Function(BookSearchPage page)? onStale,
  }) async {
    try {
      final searchPage = await _dataSource.searchBooks(
        query,
        page,
        onStale: onStale == null
            ? null
            : (cached) {
                final page = cached.toEntity();
                if (page.books.isNotEmpty) onStale(page);
              },
      );
      return Success(searchPage.toEntity());
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  SubjectBooksPage _subjectPage(SubjectBooksPageDto page) {
    return SubjectBooksPage(
      books: page.books.map((book) => book.toEntity()).toList(),
      nextOffset: page.nextOffset,
      hasMore: page.hasMore,
    );
  }

  @override
  void cancelSearch() => _dataSource.cancelSearch();
}
