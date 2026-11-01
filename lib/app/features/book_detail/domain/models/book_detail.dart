import '../../../../common/domain/models/book_summary.dart';
import '../../../../common/domain/value_equality.dart';

/// Kitap detayı alanında kullanılan temel iş modelidir.
class BookDetail {
  const BookDetail({
    required this.workId,
    required this.title,
    required this.subjects,
    required this.authorKeys,
    this.description,
    this.coverUrl,
    this.firstPublishDate,
  });

  final String workId;
  final String title;
  final String? description;
  final List<String> subjects;
  final String? coverUrl;
  final List<String> authorKeys;
  final String? firstPublishDate;

  /// Bu eserden raf özeti üretir; yayın tarihini yıla dönüştürmez.
  BookSummary toSummary({BookSummary? carried}) {
    return BookSummary(
      workId: carried != null && carried.workId.isNotEmpty
          ? carried.workId
          : workId,
      title: title.isNotEmpty ? title : carried?.title ?? '',
      authorNames: carried?.authorNames ?? const [],
      authorKeys: authorKeys.isNotEmpty
          ? authorKeys
          : carried?.authorKeys ?? const [],
      coverUrl: coverUrl ?? carried?.coverUrl,
      firstPublishYear: carried?.firstPublishYear,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is BookDetail &&
        other.workId == workId &&
        other.title == title &&
        other.description == description &&
        listEquals(other.subjects, subjects) &&
        other.coverUrl == coverUrl &&
        listEquals(other.authorKeys, authorKeys) &&
        other.firstPublishDate == firstPublishDate;
  }

  @override
  int get hashCode => Object.hash(
    workId,
    title,
    description,
    listHash(subjects),
    coverUrl,
    listHash(authorKeys),
    firstPublishDate,
  );
}
