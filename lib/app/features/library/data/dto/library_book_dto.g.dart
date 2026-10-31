// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_book_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibraryBookDto _$LibraryBookDtoFromJson(
  Map<String, dynamic> json,
) => _LibraryBookDto(
  book: const BookSummaryConverter().fromJson(json['book']),
  shelf: $enumDecode(_$LibraryShelfStatusEnumMap, json['shelf']),
  progressPercent: json['progressPercent'] == null
      ? 0
      : intOrZero(json['progressPercent']),
  currentPage: json['currentPage'] == null ? 0 : intOrZero(json['currentPage']),
  totalPages: intOrNull(json['totalPages']),
  finishedAt: const NullableDateTimeConverter().fromJson(json['finishedAt']),
  rating: intOrNull(json['rating']),
  note: json['note'] as String?,
);

Map<String, dynamic> _$LibraryBookDtoToJson(
  _LibraryBookDto instance,
) => <String, dynamic>{
  'book': const BookSummaryConverter().toJson(instance.book),
  'shelf': _$LibraryShelfStatusEnumMap[instance.shelf]!,
  'progressPercent': instance.progressPercent,
  'currentPage': instance.currentPage,
  'totalPages': instance.totalPages,
  'finishedAt': const NullableDateTimeConverter().toJson(instance.finishedAt),
  'rating': instance.rating,
  'note': instance.note,
};

const _$LibraryShelfStatusEnumMap = {
  LibraryShelfStatus.wantToRead: 'wantToRead',
  LibraryShelfStatus.reading: 'reading',
  LibraryShelfStatus.finished: 'finished',
};
