import '../../../../../core/errors/result.dart';
import '../models/book_review.dart';

/// Kitap değerlendirme verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class ReviewRepository {
  Future<Result<Unit>> saveReview(BookReview review);
}
