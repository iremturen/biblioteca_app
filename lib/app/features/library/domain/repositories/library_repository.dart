import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../models/library_book.dart';

abstract class LibraryRepository {
  Future<Result<List<LibraryBook>>> loadBooks();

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

  Future<Result<LibraryBook>> updateRating(String workId, int rating);

  Future<Result<Unit>> removeBook(String workId);
}
