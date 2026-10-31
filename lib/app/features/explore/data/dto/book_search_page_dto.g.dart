// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_search_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookSearchPageDto _$BookSearchPageDtoFromJson(Map<String, dynamic> json) =>
    _BookSearchPageDto(
      totalCount: json['numFound'] == null ? 0 : intOrZero(json['numFound']),
      books: json['docs'] == null ? const [] : _trendingBooks(json['docs']),
    );

Map<String, dynamic> _$BookSearchPageDtoToJson(_BookSearchPageDto instance) =>
    <String, dynamic>{
      'numFound': instance.totalCount,
      'docs': instance.books.map((e) => e.toJson()).toList(),
    };
