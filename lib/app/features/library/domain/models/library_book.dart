import '../../../../common/domain/models/book_summary.dart';

enum LibraryShelfStatus { wantToRead, reading, finished }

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
    return 0;
  }

  int get effectiveCurrentPage {
    if (shelf == LibraryShelfStatus.wantToRead) return 0;
    final total = totalPages;
    if (shelf == LibraryShelfStatus.finished && total != null) return total;
    return currentPage;
  }
}
