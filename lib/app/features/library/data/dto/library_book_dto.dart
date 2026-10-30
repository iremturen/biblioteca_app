import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';

class LibraryBookDto {
  const LibraryBookDto({required this.book, required this.shelf});

  final BookSummary book;
  final LibraryShelfStatus shelf;

  factory LibraryBookDto.fromFirestore(
    String documentId,
    Map<String, dynamic> data,
  ) {
    final shelfName = data['shelf'] as String?;
    return LibraryBookDto(
      book: BookSummary(
        workId: data['workId'] as String? ?? documentId,
        title: data['title'] as String? ?? '',
        authorNames: _stringList(data['authorNames']),
        authorKeys: _stringList(data['authorKeys']),
        coverUrl: data['coverUrl'] as String?,
        firstPublishYear: _toInt(data['firstPublishYear']),
      ),
      shelf: LibraryShelfStatus.values.firstWhere(
        (status) => status.name == shelfName,
        orElse: () => LibraryShelfStatus.wantToRead,
      ),
    );
  }

  factory LibraryBookDto.fromValues(
    BookSummary book,
    LibraryShelfStatus shelf,
  ) => LibraryBookDto(book: book, shelf: shelf);

  LibraryBook toEntity() => LibraryBook(book: book, shelf: shelf);

  Map<String, Object?> toFirestore() => {
    'workId': book.workId,
    'title': book.title,
    'authorNames': book.authorNames,
    'authorKeys': book.authorKeys,
    'coverUrl': book.coverUrl,
    'firstPublishYear': book.firstPublishYear,
    'shelf': shelf.name,
  };

  static List<String> _stringList(Object? raw) => raw is List
      ? raw.whereType<String>().toList(growable: false)
      : const [];

  static int? _toInt(Object? raw) => raw is num ? raw.toInt() : null;
}
