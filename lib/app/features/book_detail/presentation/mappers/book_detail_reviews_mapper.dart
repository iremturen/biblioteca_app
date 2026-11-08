import 'dart:typed_data';

import '../../../../common/domain/models/book_summary.dart';
import '../../../library/domain/models/library_book.dart';
import '../../../review/domain/models/book_review_post.dart';

class BookDetailReviewsMapper {
  const BookDetailReviewsMapper();

  List<BookReviewPost> preparePosts({
    required List<BookReviewPost> fetchedPosts,
    required BookSummary fallbackBook,
    required LibraryBook? ownBook,
    required String username,
    required String displayName,
    required Uint8List? photoBytes,
  }) {
    final posts = fetchedPosts
        .map((post) => _withBookFallback(post, fallbackBook))
        .toList();
    final hasOwnReview =
        ownBook != null &&
        (ownBook.rating != null || (ownBook.note ?? '').trim().isNotEmpty);
    if (hasOwnReview && !posts.any((post) => post.username == username)) {
      posts.add(
        BookReviewPost(
          book: ownBook.book,
          username: username,
          displayName: displayName,
          photoBytes: photoBytes,
          rating: ownBook.rating,
          note: ownBook.note,
        ),
      );
    }
    return List.unmodifiable(posts);
  }

  BookReviewPost _withBookFallback(BookReviewPost post, BookSummary book) {
    if (post.book.title.isNotEmpty) return post;
    return BookReviewPost(
      book: book,
      username: post.username,
      displayName: post.displayName,
      photoBytes: post.photoBytes,
      rating: post.rating,
      note: post.note,
    );
  }
}
