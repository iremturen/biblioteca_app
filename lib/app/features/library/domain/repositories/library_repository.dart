import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../models/library_book.dart';

/// Kitaplık verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class LibraryRepository {
  Future<void> clearCachedBooks(String userId);

  Future<Result<List<LibraryBook>>> loadBooks();

  Future<Result<List<LibraryBook>>> loadBooksForUsername(String username);

  Future<Result<LibraryBook>> saveBook(
    BookSummary book,
    LibraryShelfStatus shelf,
  );

  Future<Result<LibraryBook>> updateShelf(
    String workId,
    LibraryShelfStatus shelf,
  );

  Future<Result<LibraryBook>> updateProgress(
    String workId,
    int currentPage,
    int totalPages,
  );

  Future<Result<Unit>> removeBook(String workId);
}
