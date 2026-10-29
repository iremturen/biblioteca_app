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
}
