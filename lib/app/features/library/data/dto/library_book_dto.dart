import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/utils/json_values.dart';
import '../../domain/models/library_book.dart';

part 'library_book_dto.freezed.dart';
part 'library_book_dto.g.dart';

/// Kitaplık verisinin dış kaynaktaki biçimini temsil eder.
class BookSummaryConverter implements JsonConverter<BookSummary, Object?> {
  const BookSummaryConverter();

  @override
  BookSummary fromJson(Object? json) {
    final map = json is Map ? Map<String, dynamic>.from(json) : const {};
    final coverUrl = map['coverUrl'];
    return BookSummary(
      workId: map['workId'] is String ? map['workId'] as String : '',
      title: map['title'] is String ? map['title'] as String : '',
      authorNames: stringList(map['authorNames']),
      authorKeys: stringList(map['authorKeys']),
      coverUrl: coverUrl is String ? coverUrl : null,
      firstPublishYear: intOrNull(map['firstPublishYear']),
    );
  }

  @override
  Map<String, dynamic> toJson(BookSummary book) => {
    'workId': book.workId,
    'title': book.title,
    'authorNames': book.authorNames,
    'authorKeys': book.authorKeys,
    'coverUrl': book.coverUrl,
    'firstPublishYear': book.firstPublishYear,
  };
}

/// Kitaplık verisinin dış kaynaktaki biçimini temsil eder.
class NullableDateTimeConverter implements JsonConverter<DateTime?, Object?> {
  const NullableDateTimeConverter();

  @override
  DateTime? fromJson(Object? json) => switch (json) {
    final Timestamp timestamp => timestamp.toDate(),
    final DateTime dateTime => dateTime,
    final String value => DateTime.tryParse(value),
    _ => null,
  };

  @override
  String? toJson(DateTime? object) => object?.toIso8601String();
}

/// Kitaplık verisinin dış kaynaktaki biçimini temsil eder.
@freezed
abstract class LibraryBookDto with _$LibraryBookDto {
  const LibraryBookDto._();

  const factory LibraryBookDto({
    @BookSummaryConverter() required BookSummary book,
    required LibraryShelfStatus shelf,
    @JsonKey(fromJson: intOrZero) @Default(0) int progressPercent,
    @JsonKey(fromJson: intOrZero) @Default(0) int currentPage,
    @JsonKey(fromJson: intOrNull) int? totalPages,
    @NullableDateTimeConverter() DateTime? finishedAt,
    @JsonKey(fromJson: intOrNull) int? rating,
    String? note,
  }) = _LibraryBookDto;

  factory LibraryBookDto.fromJson(Map<String, dynamic> json) =>
      _$LibraryBookDtoFromJson(json);

  factory LibraryBookDto.fromValues({
    required BookSummary book,
    required LibraryShelfStatus shelf,
    required int progressPercent,
    required int currentPage,
    int? totalPages,
    DateTime? finishedAt,
    int? rating,
    String? note,
  }) => LibraryBookDto(
    book: book,
    shelf: shelf,
    progressPercent: progressPercent,
    currentPage: currentPage,
    totalPages: totalPages,
    finishedAt: finishedAt,
    rating: rating,
    note: note,
  );

  factory LibraryBookDto.fromFirestore(
    String documentId,
    Map<String, dynamic> data,
  ) {
    final shelfName = data['shelf'] as String?;
    final shelf =
        LibraryShelfStatus.values.any((status) => status.name == shelfName)
        ? shelfName
        : LibraryShelfStatus.wantToRead.name;
    final currentPage = intOrNull(data['currentPage']) ?? 0;
    final totalPages = intOrNull(data['totalPages']);
    final derivedProgress = totalPages != null && totalPages > 0
        ? (currentPage.clamp(0, totalPages) * 100 / totalPages).floor()
        : shelf == LibraryShelfStatus.finished.name
        ? 100
        : 0;

    return LibraryBookDto.fromJson({
      'book': {
        'workId': data['workId'] is String ? data['workId'] : documentId,
        'title': data['title'],
        'authorNames': data['authorNames'],
        'authorKeys': data['authorKeys'],
        'coverUrl': data['coverUrl'],
        'firstPublishYear': data['firstPublishYear'],
      },
      'shelf': shelf,
      'progressPercent': intOrNull(data['progressPercent']) ?? derivedProgress,
      'currentPage': currentPage,
      'totalPages': totalPages,
      'finishedAt': data['finishedAt'],
      'rating': data['rating'],
      'note': data['note'],
    });
  }

  LibraryBook toEntity() => LibraryBook(
    book: book,
    shelf: shelf,
    progressPercent: progressPercent,
    currentPage: currentPage,
    totalPages: totalPages,
    finishedAt: finishedAt,
    rating: rating,
    note: note,
  );

  Map<String, Object?> toFirestore() => {
    'workId': book.workId,
    'title': book.title,
    'authorNames': book.authorNames,
    'authorKeys': book.authorKeys,
    'coverUrl': book.coverUrl,
    'firstPublishYear': book.firstPublishYear,
    'shelf': shelf.name,
    'progressPercent': progressPercent,
    'currentPage': currentPage,
    if (totalPages != null) 'totalPages': totalPages,
    if (finishedAt != null) 'finishedAt': finishedAt,
    if (rating != null) 'rating': rating,
    if (note != null) 'note': note,
  };
}
