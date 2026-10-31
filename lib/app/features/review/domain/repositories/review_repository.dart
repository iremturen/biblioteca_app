import '../../../../../core/errors/result.dart';
import '../models/book_review.dart';

abstract class ReviewRepository {
  Future<Result<Unit>> saveReview(BookReview review);
}
