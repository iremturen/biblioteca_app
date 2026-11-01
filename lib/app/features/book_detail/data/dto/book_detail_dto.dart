import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/utils/json_values.dart';
import '../../../../common/utils/open_library_ids.dart';
import '../../../../common/utils/open_library_cover_url.dart';
import '../../../../common/utils/open_library_text_reader.dart';
import '../../domain/models/book_detail.dart';

part 'book_detail_dto.freezed.dart';
part 'book_detail_dto.g.dart';

Map<String, dynamic> _normalizeBookDetail(Map<String, dynamic> json) {
  if (json.containsKey('authorKeys') && !json.containsKey('covers')) {
    return json;
  }

  final rawSubjects = json['subjects'];
  final rawAuthors = json['authors'];
  final rawCovers = json['covers'];
  return {
    'workId': json['workId'],
    'title': json['title'],
    'description': readOpenLibraryText(json['description']),
    'subjects': rawSubjects is List
        ? rawSubjects
              .whereType<String>()
              .map((subject) => subject.trim())
              .where((subject) => subject.isNotEmpty)
              .toList()
        : json['subjects'],
    'coverId': json['coverId'] ?? _firstPositiveId(rawCovers),
    'authorKeys': json['authorKeys'] is List
        ? json['authorKeys']
        : rawAuthors is List
        ? rawAuthors
              .whereType<Map>()
              .map((author) => author['author'])
              .whereType<Map>()
              .map((author) => author['key'])
              .whereType<String>()
              .map(
                (key) => OpenLibraryIds.withoutPrefix(
                  key,
                  OpenLibraryIds.authorPrefix,
                ),
              )
              .toList()
        : const <String>[],
    'firstPublishDate': readOpenLibraryText(
      json['firstPublishDate'] ?? json['first_publish_date'],
    ),
  };
}

int? _firstPositiveId(Object? raw) {
  if (raw is! List) return null;
  for (final value in raw) {
    if (value is num && value > 0) return value.toInt();
  }
  return null;
}

/// Kitap detayı verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class BookDetailDto with _$BookDetailDto {
  const BookDetailDto._();

  const factory BookDetailDto({
    @JsonKey(fromJson: stringOrEmpty) @Default('') String workId,
    @JsonKey(fromJson: stringOrEmpty) @Default('') String title,
    String? description,
    @JsonKey(fromJson: stringList) @Default([]) List<String> subjects,
    @JsonKey(fromJson: intOrNull) int? coverId,
    @JsonKey(fromJson: stringList) @Default([]) List<String> authorKeys,
    String? firstPublishDate,
  }) = _BookDetailDto;

  factory BookDetailDto.fromJson(Map<String, dynamic> json) =>
      _$BookDetailDtoFromJson(_normalizeBookDetail(json));

  factory BookDetailDto.fromResponse(
    String workId,
    Map<String, dynamic> json,
  ) => BookDetailDto.fromJson({...json, 'workId': workId});

  BookDetail toEntity() => BookDetail(
    workId: workId,
    title: title,
    description: description,
    subjects: subjects,
    coverUrl: OpenLibraryCoverUrl.fromCoverId(coverId),
    authorKeys: authorKeys,
    firstPublishDate: firstPublishDate,
  );
}
