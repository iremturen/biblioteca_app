import 'dart:typed_data';

import 'book_review_post.dart';

class ReaderProfilePreview {
  const ReaderProfilePreview({
    required this.username,
    required this.displayName,
    required this.photoBytes,
    required this.reviews,
  });

  final String username;
  final String displayName;
  final Uint8List? photoBytes;
  final List<BookReviewPost> reviews;
}
