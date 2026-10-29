class BookSummary {
  const BookSummary({
    required this.workId,
    required this.title,
    required this.authorNames,
    this.coverId,
    this.firstPublishYear,
  });

  final String workId;
  final String title;
  final List<String> authorNames;
  final int? coverId;
  final int? firstPublishYear;

  String? get coverUrl => coverId == null
      ? null
      : 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
}
