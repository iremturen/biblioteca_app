import '../../../../../core/errors/result.dart';
import '../models/book_review.dart';
import '../models/book_review_post.dart';

/// Kitap değerlendirme verilerine erişim işlemlerinin sözleşmesini tanımlar.
abstract class ReviewRepository {
  Future<Result<Unit>> saveReview(BookReview review);

  Future<Result<Unit>> deleteReview(String workId);

  Future<Result<List<BookReviewPost>>> loadBookReviews(String workId);

  Future<Result<List<BookReviewPost>>> loadReviewFeed();

  Future<Result<List<BookReviewPost>>> loadReviewFeedPage({
    required int offset,
    required int limit,
  });

  Future<Result<List<BookReviewPost>>> loadUserReviews(String username);

  Stream<List<BookReviewPost>> watchReviewFeed();
}
