import '../../domain/models/book_detail.dart';
import '../../../explore/data/utils/open_library_cover_url.dart';

class BookDetailDto {
  const BookDetailDto({
    required this.workId,
    required this.title,
    required this.subjects,
    required this.authorKeys,
    this.description,
    this.coverId,
    this.firstPublishDate,
  });

  final String workId;
  final String title;
  final String? description;
  final List<String> subjects;
  final int? coverId;
  final List<String> authorKeys;
  final String? firstPublishDate;

  factory BookDetailDto.fromJson(String workId, Map<String, dynamic> json) {
    final rawCovers = json['covers'];
    final rawSubjects = json['subjects'];
    final rawAuthors = json['authors'];
    return BookDetailDto(
      workId: workId,
      title: json['title'] as String? ?? '',
      description: _readText(json['description']),
      subjects: rawSubjects is List
          ? rawSubjects
                .whereType<String>()
                .map((subject) => subject.trim())
                .where((subject) => subject.isNotEmpty)
                .toList()
          : const [],
      coverId: rawCovers is List ? _firstPositiveId(rawCovers) : null,
      authorKeys: rawAuthors is List
          ? rawAuthors
                .whereType<Map<String, dynamic>>()
                .map((author) => author['author'])
                .whereType<Map<String, dynamic>>()
                .map((author) => author['key'])
                .whereType<String>()
                .map(_authorId)
                .toList()
          : const [],
      firstPublishDate: _readText(json['first_publish_date']),
    );
  }

  factory BookDetailDto.fromCache(Map<String, dynamic> json) =>
      BookDetailDto.fromJson(json['workId'] as String? ?? '', json);

  BookDetail toEntity() => BookDetail(
    workId: workId,
    title: title,
    description: description,
    subjects: subjects,
    coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
    authorKeys: authorKeys,
    firstPublishDate: firstPublishDate,
  );

  Map<String, Object?> toJson() => {
    'workId': workId,
    'title': title,
    'description': description,
    'subjects': subjects,
    'covers': coverId == null ? const [] : [coverId],
    'authors': authorKeys
        .map(
          (key) => {
            'author': {'key': '/authors/$key'},
          },
        )
        .toList(),
    'first_publish_date': firstPublishDate,
  };

  static String? _readText(Object? raw) {
    if (raw is String) return raw.trim().isEmpty ? null : raw.trim();
    if (raw is Map<String, dynamic> && raw['value'] is String) {
      final value = (raw['value'] as String).trim();
      return value.isEmpty ? null : value;
    }
    return null;
  }

  static int? _firstPositiveId(List<dynamic> values) {
    for (final value in values) {
      if (value is num && value > 0) return value.toInt();
    }
    return null;
  }

  static String _authorId(String key) =>
      key.startsWith('/authors/') ? key.substring('/authors/'.length) : key;
}
