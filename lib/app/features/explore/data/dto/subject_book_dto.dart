import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/utils/open_library_cover_url.dart';

class SubjectBookDto {
  const SubjectBookDto({
    required this.key,
    required this.title,
    this.authorNames = const [],
    this.authorKeys = const [],
    this.coverId,
  });

  final String key;
  final String title;
  final List<String> authorNames;
  final List<String> authorKeys;
  final int? coverId;

  factory SubjectBookDto.fromJson(Map<String, dynamic> json) {
    final authors = json['authors'];
    return SubjectBookDto(
      key: json['key'] as String? ?? '',
      title: json['title'] as String? ?? '',
      authorNames: authors is List
          ? authors
                .whereType<Map<String, dynamic>>()
                .map((author) => author['name'])
                .whereType<String>()
                .toList()
          : const [],
      authorKeys: json['author_keys'] is List
          ? (json['author_keys'] as List<dynamic>).whereType<String>().toList()
          : authors is List
          ? authors
                .whereType<Map<String, dynamic>>()
                .map((author) => author['key'])
                .whereType<String>()
                .map(_authorId)
                .toList()
          : const [],
      coverId: _intValue(json['cover_id']),
    );
  }

  BookSummary toEntity() {
    final id = key.startsWith('/works/')
        ? key.substring('/works/'.length)
        : key;
    return BookSummary(
      workId: id,
      title: title,
      authorNames: authorNames,
      authorKeys: authorKeys,
      coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
    );
  }

  static int? _intValue(Object? value) => value is num ? value.toInt() : null;

  static String _authorId(String key) =>
      key.startsWith('/authors/') ? key.substring('/authors/'.length) : key;
}
