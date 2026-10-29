class BookSummary {
  final String workId;
  final String title;
  final List<String> authorNames;
  final String? coverUrl;
  final int? firstPublishYear;

  const BookSummary({
    required this.workId,
    required this.title,
    required this.authorNames,
    this.coverUrl,
    this.firstPublishYear,
  });
}
