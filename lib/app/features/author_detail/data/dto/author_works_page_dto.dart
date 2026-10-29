import '../../../explore/data/utils/open_library_cover_url.dart';
import '../../../explore/domain/models/book_summary.dart';
import '../../domain/models/author_works_page.dart';

class AuthorWorksPageDto {
  const AuthorWorksPageDto({
    required this.books,
    required this.nextOffset,
    required this.hasMore,
  });

  final List<AuthorWorkDto> books;
  final int nextOffset;
  final bool hasMore;

  factory AuthorWorksPageDto.fromJson(
    String authorId,
    int offset,
    Map<String, dynamic> json,
  ) {
    final entries = json['entries'];
    if (entries is! List) {
      throw const FormatException('Invalid author works response');
    }
    final books = entries
        .whereType<Map<String, dynamic>>()
        .map((entry) => AuthorWorkDto.fromJson(authorId, entry))
        .where((book) => book.workId.isNotEmpty && book.title.isNotEmpty)
        .toList();
    final links = json['links'];
    final hasMore =
        links is Map<String, dynamic> &&
        links['next'] is String &&
        books.isNotEmpty;
    return AuthorWorksPageDto(
      books: books,
      nextOffset: offset + entries.length,
      hasMore: hasMore,
    );
  }

  AuthorWorksPage toEntity() => AuthorWorksPage(
    books: books.map((book) => book.toEntity()).toList(),
    nextOffset: nextOffset,
    hasMore: hasMore,
  );

  Map<String, Object?> toJson() => {
    'books': books.map((book) => book.toJson()).toList(),
    'nextOffset': nextOffset,
    'hasMore': hasMore,
  };

  factory AuthorWorksPageDto.fromCache(Map<String, dynamic> json) =>
      AuthorWorksPageDto(
        books: (json['books'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(AuthorWorkDto.fromCache)
            .toList(),
        nextOffset: json['nextOffset'] as int? ?? 0,
        hasMore: json['hasMore'] as bool? ?? false,
      );
}

class AuthorWorkDto {
  const AuthorWorkDto({
    required this.workId,
    required this.title,
    required this.authorId,
    this.coverId,
    this.firstPublishYear,
  });

  final String workId;
  final String title;
  final String authorId;
  final int? coverId;
  final int? firstPublishYear;

  factory AuthorWorkDto.fromJson(String authorId, Map<String, dynamic> json) {
    final key = json['key'] as String? ?? '';
    return AuthorWorkDto(
      workId: _workId(key),
      title: json['title'] as String? ?? '',
      authorId: authorId,
      coverId:
          _coverId(json['covers']) ??
          _toInt(json['cover_id']) ??
          _toInt(json['cover_i']),
      firstPublishYear: _toInt(json['first_publish_year']),
    );
  }

  factory AuthorWorkDto.fromCache(Map<String, dynamic> json) => AuthorWorkDto(
    workId: json['workId'] as String? ?? '',
    title: json['title'] as String? ?? '',
    authorId: json['authorId'] as String? ?? '',
    coverId: _toInt(json['coverId']),
    firstPublishYear: _toInt(json['firstPublishYear']),
  );

  BookSummary toEntity() => BookSummary(
    workId: workId,
    title: title,
    authorNames: const [],
    authorKeys: [authorId],
    coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
    firstPublishYear: firstPublishYear,
  );

  Map<String, Object?> toJson() => {
    'workId': workId,
    'title': title,
    'authorId': authorId,
    'coverId': coverId,
    'firstPublishYear': firstPublishYear,
  };

  static String _workId(String key) =>
      key.startsWith('/works/') ? key.substring('/works/'.length) : key;

  static int? _coverId(Object? raw) {
    if (raw is! List) return null;
    for (final value in raw) {
      final id = _toInt(value);
      if (id != null && id > 0) return id;
    }
    return null;
  }

  static int? _toInt(Object? raw) => raw is num ? raw.toInt() : null;
}
