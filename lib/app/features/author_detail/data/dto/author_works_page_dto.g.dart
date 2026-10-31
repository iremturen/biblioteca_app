// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_works_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthorWorkDto _$AuthorWorkDtoFromJson(Map<String, dynamic> json) =>
    _AuthorWorkDto(
      workId: json['workId'] == null ? '' : stringOrEmpty(json['workId']),
      title: json['title'] == null ? '' : stringOrEmpty(json['title']),
      authorId: json['authorId'] == null ? '' : stringOrEmpty(json['authorId']),
      coverId: intOrNull(json['coverId']),
      firstPublishYear: intOrNull(json['firstPublishYear']),
    );

Map<String, dynamic> _$AuthorWorkDtoToJson(_AuthorWorkDto instance) =>
    <String, dynamic>{
      'workId': instance.workId,
      'title': instance.title,
      'authorId': instance.authorId,
      'coverId': instance.coverId,
      'firstPublishYear': instance.firstPublishYear,
    };

_AuthorWorksPageDto _$AuthorWorksPageDtoFromJson(Map<String, dynamic> json) =>
    _AuthorWorksPageDto(
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => AuthorWorkDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextOffset: (json['nextOffset'] as num?)?.toInt() ?? 0,
      hasMore: json['hasMore'] as bool? ?? false,
    );

Map<String, dynamic> _$AuthorWorksPageDtoToJson(_AuthorWorksPageDto instance) =>
    <String, dynamic>{
      'books': instance.books.map((e) => e.toJson()).toList(),
      'nextOffset': instance.nextOffset,
      'hasMore': instance.hasMore,
    };
