import 'dart:typed_data';

import '../../../../common/domain/models/book_summary.dart';

class BookReviewPost {
  const BookReviewPost({
    required this.book,
    required this.username,
    required this.displayName,
    required this.photoBytes,
    required this.rating,
    required this.note,
  });

  final BookSummary book;
  final String username;
  final String displayName;
  final Uint8List? photoBytes;
  final int? rating;
  final String? note;
}
