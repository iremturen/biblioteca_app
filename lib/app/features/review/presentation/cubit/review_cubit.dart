import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/failure_message.dart';
import '../../../../../core/errors/result.dart';
import '../../domain/models/book_review.dart';
import '../../domain/repositories/review_repository.dart';
import 'review_state.dart';

export 'review_state.dart';

class ReviewCubit extends Cubit<ReviewState> {
  ReviewCubit(this._repository) : super(const ReviewState());

  final ReviewRepository _repository;

  void beginRating(int? rating) {
    emit(state.copyWith(selectedRating: rating ?? 0, clearErrorMessage: true));
  }

  void selectRating(int rating) {
    emit(state.copyWith(selectedRating: rating));
  }

  void beginNote(String? note) {
    emit(state.copyWith(noteInput: note ?? '', clearErrorMessage: true));
  }

  void updateNoteInput(String value) {
    emit(state.copyWith(noteInput: value));
  }

  void clearDialog() {
    emit(state.copyWith(selectedRating: 0, noteInput: ''));
  }

  Future<bool> saveRating(String workId, int rating) =>
      _saveReview(BookReview(workId: workId, rating: rating));

  Future<bool> saveNote(String workId, String note) =>
      _saveReview(BookReview(workId: workId, note: note.trim()));

  Future<bool> _saveReview(BookReview review) async {
    emit(state.copyWith(isSaving: true, clearErrorMessage: true));
    final result = await _repository.saveReview(review);
    if (isClosed) return false;

    switch (result) {
      case Success():
        emit(state.copyWith(isSaving: false, clearErrorMessage: true));
        return true;
      case Error(failure: final failure):
        emit(
          state.copyWith(
            isSaving: false,
            errorMessage: FailureMessage.of(failure),
          ),
        );
        return false;
    }
  }
}
