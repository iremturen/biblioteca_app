import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/utils/json_values.dart';
import '../../../../common/utils/open_library_ids.dart';
import '../../../../common/utils/open_library_cover_url.dart';
import '../../domain/models/author_works_page.dart';

part 'author_works_page_dto.freezed.dart';
part 'author_works_page_dto.g.dart';

int? _firstCoverId(Object? raw) {
  if (raw is! List) return null;
  for (final value in raw) {
    final id = _positiveCoverId(value);
    if (id != null) return id;
  }
  return null;
}

int? _positiveCoverId(Object? raw) {
  final id = intOrNull(raw);
  if (id == null || id <= 0) return null;
  return id;
}

/// Yazar detayı verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class AuthorWorkDto with _$AuthorWorkDto {
  const AuthorWorkDto._();

  const factory AuthorWorkDto({
    @JsonKey(fromJson: stringOrEmpty) @Default('') String workId,
    @JsonKey(fromJson: stringOrEmpty) @Default('') String title,
    @JsonKey(fromJson: stringOrEmpty) @Default('') String authorId,
    @JsonKey(fromJson: intOrNull) int? coverId,
    @JsonKey(fromJson: intOrNull) int? firstPublishYear,
  }) = _AuthorWorkDto;

  factory AuthorWorkDto.fromJson(Map<String, dynamic> json) =>
      _$AuthorWorkDtoFromJson(json);

  factory AuthorWorkDto.fromResponse(
    String authorId,
    Map<String, dynamic> json,
  ) {
    final key = json['key'] as String? ?? '';
    return AuthorWorkDto(
      workId: OpenLibraryIds.withoutPrefix(key, OpenLibraryIds.workPrefix),
      title: json['title'] as String? ?? '',
      authorId: authorId,
      coverId:
          _firstCoverId(json['covers']) ??
          _positiveCoverId(json['cover_id']) ??
          _positiveCoverId(json['cover_i']),
      firstPublishYear: intOrNull(json['first_publish_year']),
    );
  }

  BookSummary toEntity() => BookSummary(
    workId: workId,
    title: title,
    authorNames: const [],
    authorKeys: [authorId],
    coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
    firstPublishYear: firstPublishYear,
  );
}

/// Yazar detayı verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class AuthorWorksPageDto with _$AuthorWorksPageDto {
  const AuthorWorksPageDto._();

  const factory AuthorWorksPageDto({
    @Default([]) List<AuthorWorkDto> books,
    @Default(0) int nextOffset,
    @Default(false) bool hasMore,
  }) = _AuthorWorksPageDto;

  factory AuthorWorksPageDto.fromJson(Map<String, dynamic> json) =>
      _$AuthorWorksPageDtoFromJson(json);

  factory AuthorWorksPageDto.fromResponse(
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
        .map((entry) => AuthorWorkDto.fromResponse(authorId, entry))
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
}
