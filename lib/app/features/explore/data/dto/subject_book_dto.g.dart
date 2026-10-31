// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_book_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubjectBookDto _$SubjectBookDtoFromJson(Map<String, dynamic> json) =>
    _SubjectBookDto(
      key: json['key'] == null ? '' : stringOrEmpty(json['key']),
      title: json['title'] == null ? '' : stringOrEmpty(json['title']),
      authorNames: json['authorNames'] == null
          ? const []
          : stringList(json['authorNames']),
      authorKeys: json['authorKeys'] == null
          ? const []
          : stringList(json['authorKeys']),
      coverId: intOrNull(json['coverId']),
    );

Map<String, dynamic> _$SubjectBookDtoToJson(_SubjectBookDto instance) =>
    <String, dynamic>{
      'key': instance.key,
      'title': instance.title,
      'authorNames': instance.authorNames,
      'authorKeys': instance.authorKeys,
      'coverId': instance.coverId,
    };

_SubjectBooksPageDto _$SubjectBooksPageDtoFromJson(Map<String, dynamic> json) =>
    _SubjectBooksPageDto(
      books:
          (json['books'] as List<dynamic>?)
              ?.map((e) => SubjectBookDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      nextOffset: (json['nextOffset'] as num?)?.toInt() ?? 0,
      hasMore: json['hasMore'] as bool? ?? false,
    );

Map<String, dynamic> _$SubjectBooksPageDtoToJson(
  _SubjectBooksPageDto instance,
) => <String, dynamic>{
  'books': instance.books.map((e) => e.toJson()).toList(),
  'nextOffset': instance.nextOffset,
  'hasMore': instance.hasMore,
};
