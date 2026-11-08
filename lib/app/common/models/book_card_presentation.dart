class BookCardDetail {
  const BookCardDetail({
    required this.text,
    required this.fontSize,
    required this.maxLines,
  });

  final String text;
  final double fontSize;
  final int maxLines;
}

class BookCardPresentation {
  const BookCardPresentation({required this.details});

  final List<BookCardDetail> details;
}
