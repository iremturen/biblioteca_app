import '../../../../../core/errors/result.dart';
import '../models/book_detail.dart';

/// Kitap detayı verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class BookDetailRepository {
  Future<Result<BookDetail>> loadBookDetail(String workId);
}
