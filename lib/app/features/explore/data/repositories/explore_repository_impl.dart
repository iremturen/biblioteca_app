import '../../../../../core/errors/failure.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/book_search_page.dart';
import '../../domain/models/subject_books_page.dart';
import '../../domain/repositories/explore_repository.dart';
import '../datasources/explore_data_source.dart';

class ExploreRepositoryImpl implements ExploreRepository {
  final ExploreDataSource _dataSource;

  ExploreRepositoryImpl(this._dataSource);

  @override
  Future<Result<List<BookSummary>>> loadTrendingBooks() async {
    try {
      final books = await _dataSource.loadTrendingBooks();
      return Success(books.map((book) => book.toEntity()).toList());
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  @override
  Future<Result<SubjectBooksPage>> loadCategoryBooks(
    List<String> subjectKeys,
    int offset,
  ) async {
    try {
      final page = await _dataSource.loadCategoryBooks(subjectKeys, offset);
      return Success(
        SubjectBooksPage(
          books: page.books.map((book) => book.toEntity()).toList(),
          nextOffset: page.nextOffset,
          hasMore: page.hasMore,
        ),
      );
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  @override
  Future<Result<BookSearchPage>> searchBooks(String query, int page) async {
    try {
      final searchPage = await _dataSource.searchBooks(query, page);
      return Success(searchPage.toEntity());
    } catch (_) {
      return const Error(NetworkFailure());
    }
  }

  @override
  void cancelSearch() => _dataSource.cancelSearch();
}
