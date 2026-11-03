import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../common/domain/models/book_summary.dart';
import '../../domain/models/book_detail.dart';

part 'book_detail_state.freezed.dart';

enum BookDetailStatus { initial, loading, success, failure }

/// Kitap detayı ekranında gösterilecek verileri ve durumları taşır.
@freezed
abstract class BookDetailState with _$BookDetailState {
  const factory BookDetailState({
    @Default(BookDetailStatus.initial) BookDetailStatus status,
    BookSummary? summary,
    BookDetail? detail,
    String? errorMessage,
    @Default(false) bool isDescriptionExpanded,
  }) = _BookDetailState;
}
