import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../../../common/domain/models/book_summary.dart';
import '../../domain/repositories/book_detail_repository.dart';
import 'book_detail_state.dart';

/// Kitap detayı ekranının işlemlerini ve state geçişlerini yönetir.
class BookDetailCubit extends Cubit<BookDetailState> {
  final BookDetailRepository _repository;

  BookDetailCubit(this._repository) : super(const BookDetailState());

  void toggleDescription() =>
      emit(state.copyWith(isDescriptionExpanded: !state.isDescriptionExpanded));

  Future<void> load(String workId, {BookSummary? summary}) async {
    emit(
      BookDetailState(
        status: BookDetailStatus.loading,
        summary: summary ?? state.summary,
      ),
    );
    final result = await _repository.loadBookDetail(workId);
    if (isClosed) return;

    switch (result) {
      case Success(value: final detail):
        emit(
          state.copyWith(
            status: BookDetailStatus.success,
            detail: detail,
            errorMessage: null,
          ),
        );
      case Error(failure: final failure):
        emit(
          state.copyWith(
            status: BookDetailStatus.failure,
            errorMessage: FailureMessage.of(failure),
          ),
        );
    }
  }
}
