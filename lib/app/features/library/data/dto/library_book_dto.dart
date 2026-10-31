import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/library_book.dart';

class LibraryBookDto {
  const LibraryBookDto({
    required this.book,
    required this.shelf,
    required this.progressPercent,
    required this.currentPage,
    required this.totalPages,
    this.finishedAt,
    this.rating,
    this.note,
  });

  final BookSummary book;
  final LibraryShelfStatus shelf;
  final int progressPercent;
  final int currentPage;
  final int? totalPages;
  final DateTime? finishedAt;
  final int? rating;
  final String? note;

  factory LibraryBookDto.fromFirestore(
    String documentId,
    Map<String, dynamic> data,
  ) {
    final shelfName = data['shelf'] as String?;
    final shelf = LibraryShelfStatus.values.firstWhere(
      (status) => status.name == shelfName,
      orElse: () => LibraryShelfStatus.wantToRead,
    );
    final currentPage = _toInt(data['currentPage']) ?? 0;
    final totalPages = _toInt(data['totalPages']);
    final derivedProgress = totalPages != null && totalPages > 0
        ? (currentPage.clamp(0, totalPages) * 100 / totalPages).floor()
        : shelf == LibraryShelfStatus.finished
        ? 100
        : 0;
    return LibraryBookDto(
      book: BookSummary(
        workId: data['workId'] as String? ?? documentId,
        title: data['title'] as String? ?? '',
        authorNames: _stringList(data['authorNames']),
        authorKeys: _stringList(data['authorKeys']),
        coverUrl: data['coverUrl'] as String?,
        firstPublishYear: _toInt(data['firstPublishYear']),
      ),
      shelf: shelf,
      progressPercent: _toInt(data['progressPercent']) ?? derivedProgress,
      currentPage: currentPage,
      totalPages: totalPages,
      finishedAt: _toDateTime(data['finishedAt']),
      rating: _toInt(data['rating']),
      note: data['note'] as String?,
    );
  }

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

  static List<String> _stringList(Object? raw) =>
      raw is List ? raw.whereType<String>().toList(growable: false) : const [];

  static int? _toInt(Object? raw) => raw is num ? raw.toInt() : null;

  static DateTime? _toDateTime(Object? raw) => switch (raw) {
    final Timestamp timestamp => timestamp.toDate(),
    final DateTime dateTime => dateTime,
    _ => null,
  };
}
