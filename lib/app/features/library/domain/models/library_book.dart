import '../../../../common/domain/models/book_summary.dart';

enum LibraryShelfStatus { wantToRead, reading, finished }

class LibraryBook {
  const LibraryBook({required this.book, required this.shelf});

  final BookSummary book;
  final LibraryShelfStatus shelf;

  LibraryBook copyWith({LibraryShelfStatus? shelf}) => LibraryBook(
    book: book,
    shelf: shelf ?? this.shelf,
  );
}
