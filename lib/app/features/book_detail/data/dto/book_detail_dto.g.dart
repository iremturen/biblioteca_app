// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookDetailDto _$BookDetailDtoFromJson(Map<String, dynamic> json) =>
    _BookDetailDto(
      workId: json['workId'] == null ? '' : stringOrEmpty(json['workId']),
      title: json['title'] == null ? '' : stringOrEmpty(json['title']),
      description: json['description'] as String?,
      subjects: json['subjects'] == null
          ? const []
          : stringList(json['subjects']),
      coverId: intOrNull(json['coverId']),
      authorKeys: json['authorKeys'] == null
          ? const []
          : stringList(json['authorKeys']),
      firstPublishDate: json['firstPublishDate'] as String?,
    );

Map<String, dynamic> _$BookDetailDtoToJson(_BookDetailDto instance) =>
    <String, dynamic>{
      'workId': instance.workId,
      'title': instance.title,
      'description': instance.description,
      'subjects': instance.subjects,
      'coverId': instance.coverId,
      'authorKeys': instance.authorKeys,
      'firstPublishDate': instance.firstPublishDate,
    };
