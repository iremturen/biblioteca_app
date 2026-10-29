import '../../../../../core/errors/result.dart';
import '../models/book_detail.dart';

abstract class BookDetailRepository {
  Future<Result<BookDetail>> loadBookDetail(String workId);
}
