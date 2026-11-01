import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/utils/json_values.dart';
import '../../../../common/utils/open_library_ids.dart';
import '../../../../common/utils/open_library_cover_url.dart';

part 'subject_book_dto.freezed.dart';
part 'subject_book_dto.g.dart';

Map<String, dynamic> _normalizeSubjectBook(Map<String, dynamic> json) {
  if (json.containsKey('authorNames')) return json;

  final authors = json['authors'];
  final names = <String>[];
  final keys = <String>[];
  if (json['author_keys'] is List) {
    keys.addAll((json['author_keys'] as List).whereType<String>());
  }
  if (authors is List) {
    for (final author in authors.whereType<Map>()) {
      final name = author['name'];
      if (name is String) names.add(name);
      if (json['author_keys'] is! List) {
        final key = author['key'];
        if (key is String) {
          keys.add(
            OpenLibraryIds.withoutPrefix(key, OpenLibraryIds.authorPrefix),
          );
        }
      }
    }
  }

  return {
    'key': json['key'],
    'title': json['title'],
    'authorNames': names,
    'authorKeys': keys,
    'coverId': json['coverId'] ?? json['cover_id'],
  };
}

/// Keşif verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class SubjectBookDto with _$SubjectBookDto {
  const SubjectBookDto._();

  const factory SubjectBookDto({
    @JsonKey(fromJson: stringOrEmpty) @Default('') String key,
    @JsonKey(fromJson: stringOrEmpty) @Default('') String title,
    @JsonKey(fromJson: stringList) @Default([]) List<String> authorNames,
    @JsonKey(fromJson: stringList) @Default([]) List<String> authorKeys,
    @JsonKey(fromJson: intOrNull) int? coverId,
  }) = _SubjectBookDto;

  factory SubjectBookDto.fromJson(Map<String, dynamic> json) =>
      _$SubjectBookDtoFromJson(_normalizeSubjectBook(json));

  BookSummary toEntity() {
    final id = OpenLibraryIds.withoutPrefix(key, OpenLibraryIds.workPrefix);
    return BookSummary(
      workId: id,
      title: title,
      authorNames: authorNames,
      authorKeys: authorKeys,
      coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
    );
  }
}

/// Keşif verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class SubjectBooksPageDto with _$SubjectBooksPageDto {
  const SubjectBooksPageDto._();

  const factory SubjectBooksPageDto({
    @Default([]) List<SubjectBookDto> books,
    @Default(0) int nextOffset,
    @Default(false) bool hasMore,
  }) = _SubjectBooksPageDto;

  factory SubjectBooksPageDto.fromJson(Map<String, dynamic> json) =>
      _$SubjectBooksPageDtoFromJson(json);

  factory SubjectBooksPageDto.fromResponse(
    int offset,
    int pageSize,
    Map<String, dynamic> json,
  ) {
    final rawWorks = json['works'];
    if (rawWorks is! List) {
      throw const FormatException('Invalid subject response');
    }

    final rawCount = json['work_count'];
    final nextOffset = offset + rawWorks.length;
    final hasMore = rawCount is num
        ? nextOffset < rawCount
        : rawWorks.length >= pageSize;

    return SubjectBooksPageDto(
      books: rawWorks
          .whereType<Map<String, dynamic>>()
          .map(SubjectBookDto.fromJson)
          .where((book) => book.key.isNotEmpty && book.title.isNotEmpty)
          .toList(),
      nextOffset: nextOffset,
      hasMore: hasMore,
    );
  }
}
