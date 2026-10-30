import '../../domain/models/book_detail.dart';
import '../../../../common/domain/models/book_summary.dart';

enum BookDetailStatus { initial, loading, success, failure }

class BookDetailState {
  const BookDetailState({
    this.status = BookDetailStatus.initial,
    this.summary,
    this.detail,
    this.errorMessage,
  });

  final BookDetailStatus status;
  final BookSummary? summary;
  final BookDetail? detail;
  final String? errorMessage;

  BookDetailState copyWith({
    BookDetailStatus? status,
    BookDetail? detail,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return BookDetailState(
      status: status ?? this.status,
      summary: summary,
      detail: detail ?? this.detail,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
