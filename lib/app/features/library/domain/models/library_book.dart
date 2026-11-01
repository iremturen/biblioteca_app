import '../../../../common/domain/models/book_summary.dart';

enum LibraryShelfStatus { wantToRead, reading, finished }

/// Kitaplık alanında kullanılan temel iş modelidir.
class LibraryBook {
  const LibraryBook({
    required this.book,
    required this.shelf,
    this.progressPercent = 0,
    this.currentPage = 0,
    this.totalPages,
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

  int get effectiveProgressPercent {
    if (shelf == LibraryShelfStatus.finished) return 100;
    if (shelf == LibraryShelfStatus.wantToRead) return 0;
    final total = totalPages;
    if (total != null && total > 0) {
      return (currentPage.clamp(0, total) * 100 / total).floor();
    }
    return progressPercent.clamp(0, 100);
  }

  int get effectiveCurrentPage {
    if (shelf == LibraryShelfStatus.wantToRead) return 0;
    final total = totalPages;
    if (shelf == LibraryShelfStatus.finished && total != null) return total;
    return currentPage;
  }

  LibraryBook copyWith({
    BookSummary? book,
    LibraryShelfStatus? shelf,
    int? progressPercent,
    int? currentPage,
    int? totalPages,
    DateTime? finishedAt,
    int? rating,
    String? note,
    bool clearTotalPages = false,
    bool clearFinishedAt = false,
    bool clearRating = false,
    bool clearNote = false,
  }) {
    return LibraryBook(
      book: book ?? this.book,
      shelf: shelf ?? this.shelf,
      progressPercent: progressPercent ?? this.progressPercent,
      currentPage: currentPage ?? this.currentPage,
      totalPages: clearTotalPages ? null : totalPages ?? this.totalPages,
      finishedAt: clearFinishedAt ? null : finishedAt ?? this.finishedAt,
      rating: clearRating ? null : rating ?? this.rating,
      note: clearNote ? null : note ?? this.note,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is LibraryBook &&
        other.book == book &&
        other.shelf == shelf &&
        other.progressPercent == progressPercent &&
        other.currentPage == currentPage &&
        other.totalPages == totalPages &&
        other.finishedAt == finishedAt &&
        other.rating == rating &&
        other.note == note;
  }

  @override
  int get hashCode => Object.hash(
    book,
    shelf,
    progressPercent,
    currentPage,
    totalPages,
    finishedAt,
    rating,
    note,
  );
}
