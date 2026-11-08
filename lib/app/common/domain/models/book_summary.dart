import '../../utils/value_equality.dart';

/// Birden fazla feature tarafından kullanılan kitap özetini taşır.
class BookSummary {
  final String workId;
  final String title;
  final List<String> authorNames;
  final List<String> authorKeys;
  final String? coverUrl;
  final int? firstPublishYear;

  const BookSummary({
    required this.workId,
    required this.title,
    required this.authorNames,
    this.authorKeys = const [],
    this.coverUrl,
    this.firstPublishYear,
  });

  @override
  bool operator ==(Object other) {
    return other is BookSummary &&
        other.workId == workId &&
        other.title == title &&
        listEquals(other.authorNames, authorNames) &&
        listEquals(other.authorKeys, authorKeys) &&
        other.coverUrl == coverUrl &&
        other.firstPublishYear == firstPublishYear;
  }

  @override
  int get hashCode => Object.hash(
    workId,
    title,
    listHash(authorNames),
    listHash(authorKeys),
    coverUrl,
    firstPublishYear,
  );
}
