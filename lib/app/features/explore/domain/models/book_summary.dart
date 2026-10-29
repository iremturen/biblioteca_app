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
}
