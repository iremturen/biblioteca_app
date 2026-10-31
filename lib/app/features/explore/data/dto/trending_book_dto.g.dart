// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trending_book_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrendingBookDto _$TrendingBookDtoFromJson(Map<String, dynamic> json) =>
    _TrendingBookDto(
      key: json['key'] == null ? '' : stringOrEmpty(json['key']),
      title: json['title'] == null
          ? AppStrings.exploreUntitledBook
          : _trendingTitle(json['title']),
      authorNames: json['author_name'] == null
          ? const []
          : stringList(json['author_name']),
      authorKeys: json['author_key'] == null
          ? const []
          : stringList(json['author_key']),
      coverId: intOrNull(json['cover_i']),
      firstPublishYear: intOrNull(json['first_publish_year']),
    );

Map<String, dynamic> _$TrendingBookDtoToJson(_TrendingBookDto instance) =>
    <String, dynamic>{
      'key': instance.key,
      'title': instance.title,
      'author_name': instance.authorNames,
      'author_key': instance.authorKeys,
      'cover_i': instance.coverId,
      'first_publish_year': instance.firstPublishYear,
    };
